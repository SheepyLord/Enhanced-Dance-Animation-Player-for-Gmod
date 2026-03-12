// Created by Crowbar 0.74

$modelname "humans\female_postures.mdl"

$surfaceprop "default"

$contents "solid"

$illumposition 0.05 -0.515 31.962

$cdmaterials "models\humans\female_animations\"

$attachment "forward" "ValveBiped.forward" 0 0 0 rotate 0 0 0
$attachment "anim_attachment_RH" "ValveBiped.Anim_Attachment_RH" 0 0 0 rotate -90 -90 0
$attachment "anim_attachment_LH" "ValveBiped.Anim_Attachment_LH" 0 0 0 rotate -90 -90 0
$attachment "anim_attachment_head" "ValveBiped.Bip01_Head1" 0 0 0 rotate -90 -90 0

$cbox 0 0 0 0 0 0

$bbox -3.656 -9.484 1.371 4.686 9.585 62.553

$definebone "ValveBiped.Bip01_Pelvis" "" -0.000005 -0.78846 37.913784 0 0 89.999982 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_Spine" "ValveBiped.Bip01_Pelvis" 0.000005 4.212784 -1.689857 -1.602964 89.999982 89.999982 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_Spine1" "ValveBiped.Bip01_Spine" 3.837402 0 0 0 -6.452309 0 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_Spine2" "ValveBiped.Bip01_Spine1" 3.617859 0 0 0 -0.723932 0 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_Spine4" "ValveBiped.Bip01_Spine2" 7.539783 0 0 0 8.927427 0 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_Neck1" "ValveBiped.Bip01_Spine4" 3.178295 0 0 0 12.84153 179.999841 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_Head1" "ValveBiped.Bip01_Neck1" 2.970272 0 0 0 6.295658 0 0 0 0 0 0 0
$definebone "ValveBiped.forward" "ValveBiped.Bip01_Head1" 0 0 0 0 -76 -90.000003 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Clavicle" "ValveBiped.Bip01_Spine4" 2.023708 0.90746 0.852579 -76.440397 166.164378 93.870917 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_UpperArm" "ValveBiped.Bip01_L_Clavicle" 4.983667 0 0 13.809088 -43.17936 -87.04598 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Forearm" "ValveBiped.Bip01_L_UpperArm" 11.123055 0 0 0.00001 -11.662213 -0.000001 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Hand" "ValveBiped.Bip01_L_Forearm" 11.208296 0 0.000004 -2.211894 2.080007 86.253992 0 0 0 0 0 0
$definebone "ValveBiped.Anim_Attachment_LH" "ValveBiped.Bip01_L_Hand" 2.67609 -1.71244 0 -0.000021 90.000037 90.000023 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Clavicle" "ValveBiped.Bip01_Spine4" 2.023712 0.907463 -0.852528 76.440513 166.163736 -97.982465 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_UpperArm" "ValveBiped.Bip01_R_Clavicle" 4.983665 0 0 -10.977412 -43.834949 90.098528 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Forearm" "ValveBiped.Bip01_R_UpperArm" 11.123055 -0.000001 0.000004 -0.00001 -11.66015 0 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Hand" "ValveBiped.Bip01_R_Forearm" 11.20829 0 0.000008 2.21143 2.080008 -85.770066 0 0 0 0 0 0
$definebone "ValveBiped.Anim_Attachment_RH" "ValveBiped.Bip01_R_Hand" 2.676086 -1.71244 0 0 -89.999962 -89.999982 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Thigh" "ValveBiped.Bip01_Pelvis" 3.984014 -0.000004 -0.000003 2.966031 -92.308197 -89.999982 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Calf" "ValveBiped.Bip01_L_Thigh" 15.940016 0 0 0 2.959556 0 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Foot" "ValveBiped.Bip01_L_Calf" 17.709562 0 0 -13.371105 -66.979021 -4.207672 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Toe0" "ValveBiped.Bip01_L_Foot" 6.203998 0 0 0.053508 -28.677403 -0.638618 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Thigh" "ValveBiped.Bip01_Pelvis" -3.984013 0.000008 0.000007 2.966031 -87.691938 -89.999982 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Calf" "ValveBiped.Bip01_R_Thigh" 15.940014 0 0 0 2.959557 0 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Foot" "ValveBiped.Bip01_R_Calf" 17.70956 0 0 12.672167 -67.209437 4.392066 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Toe0" "ValveBiped.Bip01_R_Foot" 6.204 0 0 -0.354373 -28.587326 -4.506371 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger4" "ValveBiped.Bip01_L_Hand" 3.549248 0.198822 -1.48947 21.265157 0.597185 -12.141544 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger41" "ValveBiped.Bip01_L_Finger4" 1.219001 0 0.000001 5.585312 -21.00574 -0.264247 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger42" "ValveBiped.Bip01_L_Finger41" 0.679996 0.000004 0 4.983475 -9.905313 0.651116 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger3" "ValveBiped.Bip01_L_Hand" 3.698009 0.267555 -0.728978 14.90962 -7.176078 -4.66995 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger31" "ValveBiped.Bip01_L_Finger3" 1.749001 0 0 1.55237 -10.895551 0.012205 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger32" "ValveBiped.Bip01_L_Finger31" 0.959995 0 0 2.257565 -13.628785 0.133213 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger2" "ValveBiped.Bip01_L_Hand" 3.768501 0.15255 0.071384 1.624104 -0.196878 5.042318 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger21" "ValveBiped.Bip01_L_Finger2" 2.037998 0.000004 0 -0.250157 -32.972588 0.086748 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger22" "ValveBiped.Bip01_L_Finger21" 1.067001 -0.000002 0 -0.324983 -5.671947 -0.071331 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger1" "ValveBiped.Bip01_L_Hand" 3.783928 -0.017258 0.794554 -12.383859 3.590778 16.236425 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger11" "ValveBiped.Bip01_L_Finger1" 1.629001 0 0 -3.819802 -26.858735 1.078936 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger12" "ValveBiped.Bip01_L_Finger11" 0.955997 0 0 -3.994669 -9.741899 0.000002 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger0" "ValveBiped.Bip01_L_Hand" 1.258965 -0.297977 1.25259 -30.375125 -37.494597 -73.854713 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger01" "ValveBiped.Bip01_L_Finger0" 1.393002 0.000004 -0.000004 0.115977 -2.497469 -0.00001 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_L_Finger02" "ValveBiped.Bip01_L_Finger01" 1.1 -0.000002 -0.000004 0.752242 -16.433292 -0.000013 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger4" "ValveBiped.Bip01_R_Hand" 3.549271 0.211411 1.487669 -21.265149 0.597181 12.141542 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger41" "ValveBiped.Bip01_R_Finger4" 1.219001 0 0 -5.585298 -21.005731 0.264247 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger42" "ValveBiped.Bip01_R_Finger41" 0.679993 0 0 -4.983459 -9.905304 -0.651113 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger3" "ValveBiped.Bip01_R_Hand" 3.698025 0.273712 0.726623 -14.909617 -7.176084 4.669951 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger31" "ValveBiped.Bip01_R_Finger3" 1.749004 -0.000008 0 -1.552369 -10.895546 -0.012201 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger32" "ValveBiped.Bip01_R_Finger31" 0.959997 0.000002 0 -2.257563 -13.628773 -0.13321 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger2" "ValveBiped.Bip01_R_Hand" 3.768499 0.151947 -0.07274 -1.624106 -0.196883 -5.042316 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger21" "ValveBiped.Bip01_R_Finger2" 2.038002 0 0 0.250155 -32.972567 -0.086746 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger22" "ValveBiped.Bip01_R_Finger21" 1.067001 0.000004 0 0.324982 -5.671928 0.071332 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger1" "ValveBiped.Bip01_R_Hand" 3.783901 -0.023956 -0.794451 12.383852 3.590766 -16.236425 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger11" "ValveBiped.Bip01_R_Finger1" 1.629001 -0.000004 0 3.819798 -26.858725 -1.078939 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger12" "ValveBiped.Bip01_R_Finger11" 0.956001 -0.000002 -0.000001 3.994663 -9.741883 -0.000009 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger0" "ValveBiped.Bip01_R_Hand" 1.258942 -0.308548 -1.250052 30.375111 -37.49458 73.854719 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger01" "ValveBiped.Bip01_R_Finger0" 1.393002 0 0.000004 -0.115963 -2.497444 -0.000005 0 0 0 0 0 0
$definebone "ValveBiped.Bip01_R_Finger02" "ValveBiped.Bip01_R_Finger01" 1.1 0 -0.000004 -0.752234 -16.433256 -0.000004 0 0 0 0 0 0

$bonemerge "ValveBiped.Bip01_Pelvis"
$bonemerge "ValveBiped.Bip01_Spine"
$bonemerge "ValveBiped.Bip01_Spine1"
$bonemerge "ValveBiped.Bip01_Spine2"
$bonemerge "ValveBiped.Bip01_Spine4"
$bonemerge "ValveBiped.Bip01_R_Clavicle"
$bonemerge "ValveBiped.Bip01_R_UpperArm"
$bonemerge "ValveBiped.Bip01_R_Forearm"
$bonemerge "ValveBiped.Bip01_R_Hand"
$bonemerge "ValveBiped.Anim_Attachment_RH"

// The 32 below is a guess until further is known about the format.
$animblocksize 64 nostall highres cachehighres

$bonesaveframe "ValveBiped.Bip01_Pelvis" position rotation
$bonesaveframe "ValveBiped.Bip01_Spine" rotation
$bonesaveframe "ValveBiped.Bip01_Spine1" rotation
$bonesaveframe "ValveBiped.Bip01_Spine2" rotation
$bonesaveframe "ValveBiped.Bip01_Spine4" rotation
$bonesaveframe "ValveBiped.Bip01_Neck1" rotation
$bonesaveframe "ValveBiped.Bip01_Head1" rotation
$bonesaveframe "ValveBiped.Bip01_L_Clavicle" rotation
$bonesaveframe "ValveBiped.Bip01_L_UpperArm" rotation
$bonesaveframe "ValveBiped.Bip01_L_Forearm" rotation
$bonesaveframe "ValveBiped.Bip01_L_Hand" rotation
$bonesaveframe "ValveBiped.Bip01_R_Clavicle" rotation
$bonesaveframe "ValveBiped.Bip01_R_UpperArm" rotation
$bonesaveframe "ValveBiped.Bip01_R_Forearm" rotation
$bonesaveframe "ValveBiped.Bip01_R_Hand" rotation
$bonesaveframe "ValveBiped.Bip01_L_Thigh" rotation
$bonesaveframe "ValveBiped.Bip01_L_Calf" rotation
$bonesaveframe "ValveBiped.Bip01_L_Foot" rotation
$bonesaveframe "ValveBiped.Bip01_R_Thigh" rotation
$bonesaveframe "ValveBiped.Bip01_R_Calf" position rotation
$bonesaveframe "ValveBiped.Bip01_R_Foot" position rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger4" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger41" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger42" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger3" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger31" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger32" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger2" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger21" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger22" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger1" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger11" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger12" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger0" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger01" rotation
$bonesaveframe "ValveBiped.Bip01_L_Finger02" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger4" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger41" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger42" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger3" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger31" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger32" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger2" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger21" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger22" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger1" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger11" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger12" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger0" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger01" rotation
$bonesaveframe "ValveBiped.Bip01_R_Finger02" rotation

$weightlist "weights_P_Chainlink_Respondin" {
	 "ValveBiped.Bip01_Pelvis" 1
	 "ValveBiped.Bip01_Spine" 1
	 "ValveBiped.Bip01_Spine1" 1
	 "ValveBiped.Bip01_Spine2" 1
	 "ValveBiped.Bip01_Spine4" 1
	 "ValveBiped.Bip01_Neck1" 1
	 "ValveBiped.Bip01_Head1" 1
	 "ValveBiped.forward" 1
	 "ValveBiped.Bip01_L_Clavicle" 1
	 "ValveBiped.Bip01_L_UpperArm" 1
	 "ValveBiped.Bip01_L_Forearm" 1
	 "ValveBiped.Bip01_L_Hand" 0
	 "ValveBiped.Anim_Attachment_LH" 0
	 "ValveBiped.Bip01_R_Clavicle" 1
	 "ValveBiped.Bip01_R_UpperArm" 1
	 "ValveBiped.Bip01_R_Forearm" 1
	 "ValveBiped.Bip01_R_Hand" 0
	 "ValveBiped.Anim_Attachment_RH" 0
	 "ValveBiped.Bip01_L_Thigh" 1
	 "ValveBiped.Bip01_L_Calf" 1
	 "ValveBiped.Bip01_L_Foot" 1
	 "ValveBiped.Bip01_L_Toe0" 1
	 "ValveBiped.Bip01_R_Thigh" 1
	 "ValveBiped.Bip01_R_Calf" 1
	 "ValveBiped.Bip01_R_Foot" 1
	 "ValveBiped.Bip01_R_Toe0" 1
	 "ValveBiped.Bip01_L_Finger4" 0
	 "ValveBiped.Bip01_L_Finger41" 0
	 "ValveBiped.Bip01_L_Finger42" 0
	 "ValveBiped.Bip01_L_Finger3" 0
	 "ValveBiped.Bip01_L_Finger31" 0
	 "ValveBiped.Bip01_L_Finger32" 0
	 "ValveBiped.Bip01_L_Finger2" 0
	 "ValveBiped.Bip01_L_Finger21" 0
	 "ValveBiped.Bip01_L_Finger22" 0
	 "ValveBiped.Bip01_L_Finger1" 0
	 "ValveBiped.Bip01_L_Finger11" 0
	 "ValveBiped.Bip01_L_Finger12" 0
	 "ValveBiped.Bip01_L_Finger0" 0
	 "ValveBiped.Bip01_L_Finger01" 0
	 "ValveBiped.Bip01_L_Finger02" 0
	 "ValveBiped.Bip01_R_Finger4" 0
	 "ValveBiped.Bip01_R_Finger41" 0
	 "ValveBiped.Bip01_R_Finger42" 0
	 "ValveBiped.Bip01_R_Finger3" 0
	 "ValveBiped.Bip01_R_Finger31" 0
	 "ValveBiped.Bip01_R_Finger32" 0
	 "ValveBiped.Bip01_R_Finger2" 0
	 "ValveBiped.Bip01_R_Finger21" 0
	 "ValveBiped.Bip01_R_Finger22" 0
	 "ValveBiped.Bip01_R_Finger1" 0
	 "ValveBiped.Bip01_R_Finger11" 0
	 "ValveBiped.Bip01_R_Finger12" 0
	 "ValveBiped.Bip01_R_Finger0" 0
	 "ValveBiped.Bip01_R_Finger01" 0
	 "ValveBiped.Bip01_R_Finger02" 0
}

$weightlist "weights_P_Chainlink_Respond" {
	 "ValveBiped.Bip01_Pelvis" 0
	 "ValveBiped.Bip01_Spine" 0
	 "ValveBiped.Bip01_Spine1" 0
	 "ValveBiped.Bip01_Spine2" 0
	 "ValveBiped.Bip01_Spine4" 0
	 "ValveBiped.Bip01_Neck1" 0
	 "ValveBiped.Bip01_Head1" 0
	 "ValveBiped.forward" 0
	 "ValveBiped.Bip01_L_Clavicle" 0
	 "ValveBiped.Bip01_L_UpperArm" 0
	 "ValveBiped.Bip01_L_Forearm" 0
	 "ValveBiped.Bip01_L_Hand" 0
	 "ValveBiped.Anim_Attachment_LH" 0
	 "ValveBiped.Bip01_R_Clavicle" 0
	 "ValveBiped.Bip01_R_UpperArm" 0
	 "ValveBiped.Bip01_R_Forearm" 0
	 "ValveBiped.Bip01_R_Hand" 0
	 "ValveBiped.Anim_Attachment_RH" 0
	 "ValveBiped.Bip01_L_Thigh" 0
	 "ValveBiped.Bip01_L_Calf" 0
	 "ValveBiped.Bip01_L_Foot" 0
	 "ValveBiped.Bip01_L_Toe0" 0
	 "ValveBiped.Bip01_R_Thigh" 0
	 "ValveBiped.Bip01_R_Calf" 0
	 "ValveBiped.Bip01_R_Foot" 0
	 "ValveBiped.Bip01_R_Toe0" 0
	 "ValveBiped.Bip01_L_Finger4" 0
	 "ValveBiped.Bip01_L_Finger41" 0
	 "ValveBiped.Bip01_L_Finger42" 0
	 "ValveBiped.Bip01_L_Finger3" 0
	 "ValveBiped.Bip01_L_Finger31" 0
	 "ValveBiped.Bip01_L_Finger32" 0
	 "ValveBiped.Bip01_L_Finger2" 0
	 "ValveBiped.Bip01_L_Finger21" 0
	 "ValveBiped.Bip01_L_Finger22" 0
	 "ValveBiped.Bip01_L_Finger1" 0
	 "ValveBiped.Bip01_L_Finger11" 0
	 "ValveBiped.Bip01_L_Finger12" 0
	 "ValveBiped.Bip01_L_Finger0" 0
	 "ValveBiped.Bip01_L_Finger01" 0
	 "ValveBiped.Bip01_L_Finger02" 0
	 "ValveBiped.Bip01_R_Finger4" 0
	 "ValveBiped.Bip01_R_Finger41" 0
	 "ValveBiped.Bip01_R_Finger42" 0
	 "ValveBiped.Bip01_R_Finger3" 0
	 "ValveBiped.Bip01_R_Finger31" 0
	 "ValveBiped.Bip01_R_Finger32" 0
	 "ValveBiped.Bip01_R_Finger2" 0
	 "ValveBiped.Bip01_R_Finger21" 0
	 "ValveBiped.Bip01_R_Finger22" 0
	 "ValveBiped.Bip01_R_Finger1" 0
	 "ValveBiped.Bip01_R_Finger11" 0
	 "ValveBiped.Bip01_R_Finger12" 0
	 "ValveBiped.Bip01_R_Finger0" 0
	 "ValveBiped.Bip01_R_Finger01" 0
	 "ValveBiped.Bip01_R_Finger02" 0
}

$animation "@P_Chainlink_Respondin_corrective_animation" "female_postures_anims\@P_Chainlink_Respondin_corrective_animation.smd" {
}

$animation "@P_Chainlink_Respondout_corrective_animation" "female_postures_anims\@P_Chainlink_Respondout_corrective_animation.smd" {
}

$animation "@P_shiftrightin_corrective_animation" "female_postures_anims\@P_shiftrightin_corrective_animation.smd" {
}

$animation "@P_shiftrightout_corrective_animation" "female_postures_anims\@P_shiftrightout_corrective_animation.smd" {
}

$animation "@p_shiftleftin_corrective_animation" "female_postures_anims\@p_shiftleftin_corrective_animation.smd" {
}

$animation "@p_shiftleftout_corrective_animation" "female_postures_anims\@p_shiftleftout_corrective_animation.smd" {
}

$animation "@Scan_Skies_Respondin_corrective_animation" "female_postures_anims\@Scan_Skies_Respondin_corrective_animation.smd" {
}

$animation "@Scan_Skies_Respondout_corrective_animation" "female_postures_anims\@Scan_Skies_Respondout_corrective_animation.smd" {
}

$animation "@p_arlene_postidlein_corrective_animation" "female_postures_anims\@p_arlene_postidlein_corrective_animation.smd" {
}

$animation "@p_arlene_postidleout_corrective_animation" "female_postures_anims\@p_arlene_postidleout_corrective_animation.smd" {
}

$animation "@p_arrest_Uprightin_corrective_animation" "female_postures_anims\@p_arrest_Uprightin_corrective_animation.smd" {
}

$animation "@p_arrest_Uprightout_corrective_animation" "female_postures_anims\@p_arrest_Uprightout_corrective_animation.smd" {
}

$animation "@p_bouncingin_corrective_animation" "female_postures_anims\@p_bouncingin_corrective_animation.smd" {
}

$animation "@p_bouncingout_corrective_animation" "female_postures_anims\@p_bouncingout_corrective_animation.smd" {
}

$animation "@p_stepleftin_corrective_animation" "female_postures_anims\@p_stepleftin_corrective_animation.smd" {
}

$animation "@p_stepleftout_corrective_animation" "female_postures_anims\@p_stepleftout_corrective_animation.smd" {
}

$animation "@p_jumpupin_corrective_animation" "female_postures_anims\@p_jumpupin_corrective_animation.smd" {
}

$animation "@p_jumpupout_corrective_animation" "female_postures_anims\@p_jumpupout_corrective_animation.smd" {
}

$animation "@p_balance_toesin_corrective_animation" "female_postures_anims\@p_balance_toesin_corrective_animation.smd" {
}

$animation "@p_balance_toesout_corrective_animation" "female_postures_anims\@p_balance_toesout_corrective_animation.smd" {
}

$animation "@p_bendoverin_corrective_animation" "female_postures_anims\@p_bendoverin_corrective_animation.smd" {
}

$animation "@p_bendoverout_corrective_animation" "female_postures_anims\@p_bendoverout_corrective_animation.smd" {
}

$animation "@p_stepinin_corrective_animation" "female_postures_anims\@p_stepinin_corrective_animation.smd" {
}

$animation "@p_stepinout_corrective_animation" "female_postures_anims\@p_stepinout_corrective_animation.smd" {
}

$sequence "reference" {
	"female_postures_anims\reference_female.smd"
	fps 1
}

$sequence "initialize" {
	"female_postures_anims\initialize.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
}

$sequence "P_Chainlink_Respondloop" {
	"female_postures_anims\P_Chainlink_Respondloop.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	realtime
	fps 30
	loop
}

$sequence "P_Chainlink_Respondin" {
	"female_postures_anims\P_Chainlink_Respondin.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@P_Chainlink_Respondin_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "P_Chainlink_Respondout" {
	"female_postures_anims\P_Chainlink_Respondout.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@P_Chainlink_Respondout_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "P_Chainlink_Respond" {
	"female_postures_anims\P_Chainlink_Respond.smd"
	fadein 0.2
	fadeout 0.2
	keyvalues
	{
		faceposer 
		{
			"type" "posture"
			"tags"			 
			{
				"apex" "10"
				"loop" "40"
				"end" "50"
			}
			"endmatch" "loop"
			"thumbnail_frame" "40"
		}
	}
	blendlayer "P_Chainlink_Respondloop" 0 40 50 75 spline
	blendlayer "P_Chainlink_Respondin" 0 0 40 40
	blendlayer "P_Chainlink_Respondout" 50 50 75 75
	fps 30
	weightlist "weights_P_Chainlink_Respond"
}

$sequence "P_shiftrightloop" {
	"female_postures_anims\P_shiftrightloop.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	realtime
	fps 20
	loop
}

$sequence "P_shiftrightin" {
	"female_postures_anims\P_shiftrightin.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@P_shiftrightin_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "P_shiftrightout" {
	"female_postures_anims\P_shiftrightout.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@P_shiftrightout_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "P_shiftright" {
	"female_postures_anims\P_shiftright.smd"
	fadein 0.2
	fadeout 0.2
	keyvalues
	{
		faceposer 
		{
			"type" "posture"
			"tags"			 
			{
				"apex" "16"
				"loop" "22"
				"end" "38"
			}
			"endmatch" "loop"
			"thumbnail_frame" "22"
		}
	}
	blendlayer "P_shiftrightloop" 0 22 38 55 spline
	blendlayer "P_shiftrightin" 0 0 22 22
	blendlayer "P_shiftrightout" 38 38 55 55
	fps 30
	weightlist "weights_P_Chainlink_Respond"
}

$sequence "p_shiftleftloop" {
	"female_postures_anims\p_shiftleftloop.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	realtime
	fps 20
	loop
}

$sequence "p_shiftleftin" {
	"female_postures_anims\p_shiftleftin.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_shiftleftin_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_shiftleftout" {
	"female_postures_anims\p_shiftleftout.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_shiftleftout_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_shiftleft" {
	"female_postures_anims\p_shiftleft.smd"
	fadein 0.2
	fadeout 0.2
	keyvalues
	{
		faceposer 
		{
			"type" "posture"
			"tags"			 
			{
				"apex" "14"
				"loop" "20"
				"end" "35"
			}
			"endmatch" "loop"
			"thumbnail_frame" "20"
		}
	}
	blendlayer "p_shiftleftloop" 0 20 35 55 spline
	blendlayer "p_shiftleftin" 0 0 20 20
	blendlayer "p_shiftleftout" 35 35 55 55
	fps 30
	weightlist "weights_P_Chainlink_Respond"
}

$sequence "Scan_Skies_Respondloop" {
	"female_postures_anims\Scan_Skies_Respondloop.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	realtime
	fps 10
	loop
}

$sequence "Scan_Skies_Respondin" {
	"female_postures_anims\Scan_Skies_Respondin.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@Scan_Skies_Respondin_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "Scan_Skies_Respondout" {
	"female_postures_anims\Scan_Skies_Respondout.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@Scan_Skies_Respondout_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "Scan_Skies_Respond" {
	"female_postures_anims\Scan_Skies_Respond.smd"
	fadein 0.2
	fadeout 0.2
	keyvalues
	{
		faceposer 
		{
			"type" "posture"
			"tags"			 
			{
				"apex" "10"
				"loop" "30"
				"end" "40"
			}
			"endmatch" "loop"
			"thumbnail_frame" "30"
		}
	}
	blendlayer "Scan_Skies_Respondloop" 0 30 40 70 spline
	blendlayer "Scan_Skies_Respondin" 0 0 30 30
	blendlayer "Scan_Skies_Respondout" 40 40 70 70
	fps 30
	weightlist "weights_P_Chainlink_Respond"
}

$sequence "p_arlene_postidleloop" {
	"female_postures_anims\p_arlene_postidleloop.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	realtime
	fps 30
	loop
}

$sequence "p_arlene_postidlein" {
	"female_postures_anims\p_arlene_postidlein.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_arlene_postidlein_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_arlene_postidleout" {
	"female_postures_anims\p_arlene_postidleout.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_arlene_postidleout_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_arlene_postidle" {
	"female_postures_anims\p_arlene_postidle.smd"
	fadein 0.2
	fadeout 0.2
	keyvalues
	{
		faceposer 
		{
			"type" "posture"
			"tags"			 
			{
				"apex" "20"
				"loop" "40"
				"end" "50"
			}
			"endmatch" "loop"
			"thumbnail_frame" "40"
		}
	}
	blendlayer "p_arlene_postidleloop" 0 40 50 70 spline
	blendlayer "p_arlene_postidlein" 0 0 40 40
	blendlayer "p_arlene_postidleout" 50 50 70 70
	fps 30
	weightlist "weights_P_Chainlink_Respond"
}

$sequence "p_arrest_Uprightloop" {
	"female_postures_anims\p_arrest_Uprightloop.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	realtime
	fps 30
	loop
}

$sequence "p_arrest_Uprightin" {
	"female_postures_anims\p_arrest_Uprightin.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_arrest_Uprightin_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
}

$sequence "p_arrest_Uprightout" {
	"female_postures_anims\p_arrest_Uprightout.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_arrest_Uprightout_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
}

$sequence "p_arrest_Upright" {
	"female_postures_anims\p_arrest_Upright.smd"
	fadein 0.2
	fadeout 0.2
	keyvalues
	{
		faceposer 
		{
			"type" "posture"
			"tags"			 
			{
				"apex" "20"
				"loop" "40"
				"end" "50"
			}
			"endmatch" "loop"
			"thumbnail_frame" "40"
		}
	}
	blendlayer "p_arrest_Uprightloop" 0 40 50 100 spline
	blendlayer "p_arrest_Uprightin" 0 0 40 40
	blendlayer "p_arrest_Uprightout" 50 50 100 100
	fps 30
	weightlist "weights_P_Chainlink_Respond"
}

$sequence "p_bouncingloop" {
	"female_postures_anims\p_bouncingloop.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	realtime
	fps 30
	loop
}

$sequence "p_bouncingin" {
	"female_postures_anims\p_bouncingin.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_bouncingin_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_bouncingout" {
	"female_postures_anims\p_bouncingout.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_bouncingout_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_bouncing" {
	"female_postures_anims\p_bouncing.smd"
	fadein 0.2
	fadeout 0.2
	keyvalues
	{
		faceposer 
		{
			"type" "posture"
			"tags"			 
			{
				"apex" "12"
				"loop" "28"
				"end" "39"
			}
			"endmatch" "loop"
			"thumbnail_frame" "28"
		}
	}
	blendlayer "p_bouncingloop" 0 28 39 53 spline
	blendlayer "p_bouncingin" 0 0 28 28
	blendlayer "p_bouncingout" 39 39 53 53
	fps 30
	weightlist "weights_P_Chainlink_Respond"
}

$sequence "p_stepleftloop" {
	"female_postures_anims\p_stepleftloop.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	realtime
	fps 30
	loop
}

$sequence "p_stepleftin" {
	"female_postures_anims\p_stepleftin.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_stepleftin_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_stepleftout" {
	"female_postures_anims\p_stepleftout.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_stepleftout_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_stepleft" {
	"female_postures_anims\p_stepleft.smd"
	fadein 0.2
	fadeout 0.2
	keyvalues
	{
		faceposer 
		{
			"type" "posture"
			"tags"			 
			{
				"apex" "30"
				"loop" "44"
				"end" "68"
			}
			"endmatch" "loop"
			"thumbnail_frame" "44"
		}
	}
	blendlayer "p_stepleftloop" 0 44 68 88 spline
	blendlayer "p_stepleftin" 0 0 44 44
	blendlayer "p_stepleftout" 68 68 88 88
	fps 30
	weightlist "weights_P_Chainlink_Respond"
}

$sequence "p_jumpuploop" {
	"female_postures_anims\p_jumpuploop.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	realtime
	fps 30
	loop
}

$sequence "p_jumpupin" {
	"female_postures_anims\p_jumpupin.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_jumpupin_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_jumpupout" {
	"female_postures_anims\p_jumpupout.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_jumpupout_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_jumpup" {
	"female_postures_anims\p_jumpup.smd"
	fadein 0.2
	fadeout 0.2
	keyvalues
	{
		faceposer 
		{
			"type" "posture"
			"tags"			 
			{
				"apex" "4"
				"loop" "7"
				"end" "32"
			}
			"endmatch" "loop"
			"thumbnail_frame" "7"
		}
	}
	blendlayer "p_jumpuploop" 0 7 32 39 spline
	blendlayer "p_jumpupin" 0 0 7 7
	blendlayer "p_jumpupout" 32 32 39 39
	fps 30 
	weightlist "weights_P_Chainlink_Respond"
}

$sequence "p_balance_toesloop" {
	"female_postures_anims\p_balance_toesloop.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	realtime
	fps 30
	loop
}

$sequence "p_balance_toesin" {
	"female_postures_anims\p_balance_toesin.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_balance_toesin_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_balance_toesout" {
	"female_postures_anims\p_balance_toesout.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_balance_toesout_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_balance_toes" {
	"female_postures_anims\p_balance_toes.smd"
	fadein 0.2
	fadeout 0.2
	keyvalues
	{
		faceposer 
		{
			"type" "posture"
			"tags"			 
			{
				"apex" "18"
				"loop" "30"
				"end" "68"
			}
			"endmatch" "loop"
			"thumbnail_frame" "30"
		}
	}
	blendlayer "p_balance_toesloop" 0 30 68 90 spline
	blendlayer "p_balance_toesin" 0 0 30 30
	blendlayer "p_balance_toesout" 68 68 90 90
	fps 30
	weightlist "weights_P_Chainlink_Respond"
}

$sequence "p_bendoverloop" {
	"female_postures_anims\p_bendoverloop.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	realtime
	fps 30
	loop
}

$sequence "p_bendoverin" {
	"female_postures_anims\p_bendoverin.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_bendoverin_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_bendoverout" {
	"female_postures_anims\p_bendoverout.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_bendoverout_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_bendover" {
	"female_postures_anims\p_bendover.smd"
	fadein 0.2
	fadeout 0.2
	keyvalues
	{
		faceposer 
		{
			"type" "posture"
			"tags"			 
			{
				"apex" "15"
				"loop" "20"
				"end" "20"
			}
			"endmatch" "loop"
			"thumbnail_frame" "20"
		}
	}
	blendlayer "p_bendoverloop" 0 20 20 65 spline
	blendlayer "p_bendoverin" 0 0 20 20
	blendlayer "p_bendoverout" 20 20 65 65
	fps 30
	weightlist "weights_P_Chainlink_Respond"
}

$sequence "p_stepinloop" {
	"female_postures_anims\p_stepinloop.smd"
	fadein 0.2
	fadeout 0.2
	hidden
	realtime
	fps 30
	loop
}

$sequence "p_stepinin" {
	"female_postures_anims\p_stepinin.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_stepinin_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_stepinout" {
	"female_postures_anims\p_stepinout.smd"
	delta
	// Crowbar writes this subtract option to prevent jigglebone and poseparameter problems when delta sequences are recompiled.
	subtract "@p_stepinout_corrective_animation" 0
	fadein 0.2
	fadeout 0.2
	hidden
	fps 30
	weightlist "weights_P_Chainlink_Respondin"
}

$sequence "p_stepin" {
	"female_postures_anims\p_stepin.smd"
	fadein 0.2
	fadeout 0.2
	keyvalues
	{
		faceposer 
		{
			"type" "posture"
			"tags"			 
			{
				"apex" "19"
				"loop" "30"
				"end" "50"
			}
			"endmatch" "loop"
			"thumbnail_frame" "30"
		}
	}
	blendlayer "p_stepinloop" 0 30 50 70 spline
	blendlayer "p_stepinin" 0 0 30 30
	blendlayer "p_stepinout" 50 50 70 70
	fps 30
	weightlist "weights_P_Chainlink_Respond"
}

$bonemerge "ValveBiped.Bip01_Pelvis"
$bonemerge "ValveBiped.Bip01_Spine"
$bonemerge "ValveBiped.Bip01_Spine1"
$bonemerge "ValveBiped.Bip01_Spine2"
$bonemerge "ValveBiped.Bip01_Spine4"
$bonemerge "ValveBiped.Bip01_R_Clavicle"
$bonemerge "ValveBiped.Bip01_R_UpperArm"
$bonemerge "ValveBiped.Bip01_R_Forearm"
$bonemerge "ValveBiped.Bip01_R_Hand"
$bonemerge "ValveBiped.Anim_Attachment_RH"

$origin 0 0 2.40

$sequence referencef "female_postures_anims/reference_female" fps 1
$animation a_proportions "female_postures_anims/proportions" subtract referencef 0
$sequence proportions a_proportions predelta

$sequence reference_pre "female_postures_anims/proportions" fps 1
$animation s_proportions "female_postures_anims/reference_female" subtract reference_pre 0
$sequence revproportions s_proportions predelta

$sequence Bad_Bad_Water_sheepylord "female_postures_anims/Bad_Bad_Water_sheepylord" fps 30 addlayer revproportions frames 0 5000
$sequence Bad_Bad_Water_sheepylord_2 "female_postures_anims/Bad_Bad_Water_sheepylord" fps 30 addlayer revproportions frames 5001 6736
$sequence Your_Happy_Face_sheepylord "female_postures_anims/Your_Happy_Face_sheepylord" fps 30 addlayer revproportions
$sequence Shake_It_sheepylord "female_postures_anims/Shake_It_sheepylord" fps 30 addlayer revproportions frames 0 5000
$sequence Shake_It_sheepylord_2 "female_postures_anims/Shake_It_sheepylord" fps 30 addlayer revproportions frames 5001 6795
$sequence Super_Idol_sheepylord "female_postures_anims/Super_Idol_sheepylord" fps 30 addlayer revproportions
$sequence Summertime_sheepylord "female_postures_anims/Summertime_sheepylord" fps 30 addlayer revproportions
$sequence Cherish_Blossom_sheepylord "female_postures_anims/Cherish_Blossom_sheepylord" fps 30 addlayer revproportions
$sequence Renai_Circulation_sheepylord "female_postures_anims/Renai_Circulation_sheepylord" fps 30 addlayer revproportions
$sequence Idol_sheepylord "female_postures_anims/Idol_sheepylord" fps 30 addlayer revproportions frames 0 5000
$sequence Idol_sheepylord_2 "female_postures_anims/Idol_sheepylord" fps 30 addlayer revproportions frames 5001 6398
$sequence GongxiFacai_sheepylord "female_postures_anims/GongxiFacai_sheepylord" fps 30 addlayer revproportions frames 0 5000
$sequence GongxiFacai_sheepylord_2 "female_postures_anims/GongxiFacai_sheepylord" fps 30 addlayer revproportions frames 5001 6736
$sequence Kawaikutegomen_sheepylord "female_postures_anims/Kawaikutegomen_sheepylord" fps 30 addlayer revproportions
$sequence Blue_and_White_Porcelain_sheepylord "female_postures_anims/Blue_and_White_Porcelain_sheepylord" fps 30 addlayer revproportions frames 0 5000
$sequence Blue_and_White_Porcelain_sheepylord_2 "female_postures_anims/GongxiFacai_sheepylord" fps 30 addlayer revproportions frames 5001 5482
$sequence Sunshine_Rainbow_White_Pony_sheepylord "female_postures_anims/Sunshine_Rainbow_White_Pony_sheepylord" fps 30 addlayer revproportions frames 0 3045
$sequence Sunny_Sunny_Delight_sheepylord "female_postures_anims/Sunny_Sunny_Delight_sheepylord" fps 30 addlayer revproportions frames 0 2009
$sequence Gee_sheepylord "female_postures_anims/Gee_sheepylord" fps 30 addlayer revproportions frames 0 5000
$sequence Gee_sheepylord_2 "female_postures_anims/Gee_sheepylord" fps 30 addlayer revproportions frames 5001 6051
$sequence Wo_Ai_Ni_Shanghai_Crab_sheepylord "female_postures_anims/Wo_Ai_Ni_Shanghai_Crab_sheepylord" fps 30 addlayer revproportions frames 0 3366
$sequence My_Cozy_Time_sheepylord "female_postures_anims/My_Cozy_Time_sheepylord" fps 30 addlayer revproportions frames 0 5000
$sequence My_Cozy_Time_sheepylord_2 "female_postures_anims/My_Cozy_Time_sheepylord" fps 30 addlayer revproportions frames 5001 6280
