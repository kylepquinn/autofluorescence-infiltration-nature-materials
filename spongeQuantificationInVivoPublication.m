%%%% Code for computing cellular infiltration into sponge regions
%
% Used in the following paper:
% Force-responsive biomaterials promote tissue repair via harvesting and 
% cell-activated delivery of endogenous growth factors in vivo and ex vivo
%
% Written by: Marcos Rodriguez (mmr021@uark.edu) 
% Maintained by: Kyle Quinn (kyle.quinn@tufts.edu)
%                Quantitative Optical Imaging Laboratory (Quinn Lab)
%                Tufts University    
%                Medford, MA 02144
% Last modified: 6/15/26 
%--------------------------------------------------------------------------
% Description: The SHG signal produced by the collagen is 
% used to develop a convex hull that encloses the sponge's boundaries. 
% The mean fluorescence intensity detected at 525 nm emission within the 
% convex hull is obtained for every image to quantify the autofluorescence 
% produced by the tissue surrounding the sponge.
%--------------------------------------------------------------------------
%% Quantify tissue integration from In Vivo images of TrAPs sponges
%% Close and clear everything
close all;
clearvars;
clc;
%% Directory Name
maindir='\\batty\scarif\Marcos\7. Collaborations\TrAPs\In Vivo\In Vivo Sponge Center';
cd(maindir);
%% Begin loops to process datas
% day, mouse id and location come in loop
q=dir('*Processed*');
qq=struct2cell(q);
ll=length(q);
for diri = 1:ll % Loop determines day
    clearvars -except q qq ll diri maindir
    q3=char(qq(1,diri));
    cd([maindir,'\',q3]);
    q4=dir('*G*');
    lq4=length(q4);
    q5=struct2cell(q4);
    for dirii=1:lq4 % Loop determines mouse ID
        q6(dirii)=[q5(1,dirii)];
        q7=char(q6(dirii));
        cd([maindir,'\',q3,'\',q7])
        q8=dir('*0*');
        lq8=length(q8);
        q9=struct2cell(q8);
        for diriii=1:lq8 % Loop determines image stack #
            q10(diriii)=[q9(1,diriii)];
            q11=char(q10(diriii));
            cd([maindir,'\',q3,'\',q7,'\',q11]);
            q12=dir('*ROI*');
            lq12=length(q12);
            q13=struct2cell(q12);
            for diriv = 1:lq12 % Loop determines ROI
                q14(diriv)=[q13(1,diriv)];
                foldername=char(q14(diriv));
                % This is the final load directory
                cd([maindir,'\',q3,'\',q7,'\',q11,'\',foldername]);
                % Load normalized and registered 855 image
                g855 = double(imread('855GreenNormReg.TIFF'));
                uv855 = double(imread('855UVNormReg.TIFF'));
                % Blur original SHG image to remove noise. 
                shgMask = imgaussfilt(uv855,3)>0.46;
                % Create convex hull mask of sponge.
                chull = bwconvhull(shgMask);
                % TPEF within hull (chull)
                gchull = mean(g855(chull));
                % Noise of green channel
                gmin = min(min(g855));
                % Prepare csv of data
                datalabl = ["greenhull","greenmin"]';
                data = [gchull,gmin]';
                datatab = table(datalabl,data);
                % Write data
                writetable(rows2vars(datatab),[q11,'_',foldername,'_data.csv']);
                % Write masks
                imwrite(uint8(shgMask.*255),'shgMask.TIFF');
                imwrite(uint8(chull.*255),'shgcHull.TIFF');
            end
        end
    end
end
