Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5E7606A31D
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 13:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VanyCj11;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cIZMo9Or
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcjhd-0005JH-OW; Sun, 13 Dec 2026 08:33:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcjhS-0005Dc-Ty
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 08:33:16 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcjhQ-0000Oo-6E
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 08:33:14 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIb0UH829608
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 13:33:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 mdUtuFTV89R/E9NFx+/zLBiS3WqAIkAIplUE+DsKgC4=; b=VanyCj11yIKspprv
 BvFXQvrhFnikHEouhibsDidFkG700+t7q2DCdtyNPjjeHl1TyitePEx1D1fRxtkQ
 5QJ8S+ssmFeJEezjWnBzQOPeKyP0gpT21w2pHBMOAAR63uwjenLavtrqV8pXqiAX
 CNQz61tLQKCIm6cWNV5tiYWnTAGs/7KLGlCEhr1cy6etb0r4KzqW2yeY/WtQjF39
 fsg/RvfMDhUMEboqUErxWynUofBo1/hnO0Q8SCNWnQ1/F+ySzzZcbmLrerTD6uMe
 r3u0a9D5Xo/NLLplS2FYzKjwf8WeIhlaDv0XZa8/zGyF95FJ1A3vmU6eh+A0P2XW
 RRO4BA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhasnu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 13:33:10 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id
 71dfb90a1353d-5f03a63cf46so718644e0c.3
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 05:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797168789; x=1797773589; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mdUtuFTV89R/E9NFx+/zLBiS3WqAIkAIplUE+DsKgC4=;
 b=cIZMo9Or5StXt66jwVcb7C1gAEY2Y7jT2naxV0tbjoSiOQU2db3pYNKe9TlQigfjJH
 yowTsJ4eazAl9Kar+ekx8FbuCHyw4ULvkPO+yDIjCXNYgbxNNCB4z0OZmcFLIp4VX8Pm
 ltQC6euDaJggJGjknXJh3t983+t2mLOWSN1SrMq8NyUvlzkQPCB18hzjR/uSHbhjMxvH
 S8N5kQ8wIYl6eeLJDpg2aGCo/wUZWApflB/BKaMEfVAdSy6rXp4k1dX9cKZtuGfpl9zR
 zLMUcdHcIAb8hFCzGmzsRH4qDN5gYDCeKqyTI+oTMOYuy5z3IM5jYI1lRHpPik1jaBKn
 XJKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797168789; x=1797773589;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mdUtuFTV89R/E9NFx+/zLBiS3WqAIkAIplUE+DsKgC4=;
 b=WyrfJZCwODd3LJQqZVHphhHr8kh456FV1Eiuz/6bVWXrNSUWyCe2RQaViBi8iCqurf
 vyotd9AQR+ImAihUQ/yTcqw6lGq2F+52eA36GKF+1eVPu0hKODFt5PiQ0JsLY/+Z5RiR
 6dhQ0erZedZCJHtVXZwBf16RbLYwqvdKqYTJtSZd81huCRsCS5JXrzf6KNQz1yctd1tE
 Wqs07dGIIHTYUqE8dNZp8CbPJknWiqLXNTqXeggM+ITq0ESYe3DT8HPkB7nvpzSjKU9z
 zZDyxxx2wPRmCVq5qbXPu6gGoTmkG7Nf8uKTQLAHc5ioNTfgUu/xUUY2HnYdCyuI/zoG
 KxpA==
X-Forwarded-Encrypted: i=1;
 AL+hErEukUoz++gRgrnXIOYkMlKCimFcHTF35wqRdp1steFz7VaYIscdLeRHO4KknGAZmFF4ZEFKA8aMCXf6@nongnu.org
X-Gm-Message-State: AB4q+uGroiaLqzo7aC3cJY2QPUza2TsFR6lqSkEQq2GwuKHZuGyRaGET
 gkwFPSK+Wil40I0qBWpEwBSPmohJMmv3jCbNSY3Y4dhkFYEMlwecg0wURk5F9kOLOvVV8NGeq41
 KKA8pfzIhmPsa676BsksuIQphp+LXMPpRshnHm0tGjPp4cX2YDXkg9UIzEQ==
X-Gm-Gg: AZFdTZcjVhH7sTeweeyViRa4X+QTqTagvYsV8tTPFbH7GFL/xESr1APoB/cijC1YwTk
 eWbUydHkG3RPgP77/IOdDrlY0dFNG7zaE+wDlaSfkdVrdhyWxTaTOIppvgmBmzRO59Elrc25JqY
 fylPTMBYYtk+YhQ7DXkFCn4h0+lQ5nRp51PIStcDGK6oevc0BdCoedGdk3wVM4ydrsM2kw04O82
 x+apLF+l8wDwoiu254LEuxHFJzUZdxY1kxZ/mnWHOLMKAVk8w7+Vz0oSRb00/c7PeSFQhJFEZf+
 OiUxsPOilLpdEwxF9PwwwlOX6zaz+pe6yV5l4vvofa3pApGCH1+7kosmuFguUeHVOk2FmXMGjZV
 wZVHeetSMuhoMMhO1HeQD26/xxGz5FE4oELFcDnD5WccnniR8EUZR4wJsxqAt4RJr0/TOht+Sm8
 woKGH7w96ECIlHkLa3TA==
X-Received: by 2002:a05:6102:5489:b0:7c3:fc96:fbdc with SMTP id
 ada2fe7eead31-7db8e19939emr1798482137.37.1797168789538; 
 Sun, 13 Dec 2026 05:33:09 -0800 (PST)
X-Received: by 2002:a05:6102:5489:b0:7c3:fc96:fbdc with SMTP id
 ada2fe7eead31-7db8e19939emr1798472137.37.1797168788903; 
 Sun, 13 Dec 2026 05:33:08 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64a152790sm3700558f8f.5.2026.12.13.05.33.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 05:33:08 -0800 (PST)
Message-ID: <856eef30-917e-4b75-8f76-f5871f2bc4de@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 14:33:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding I/O
To: =?UTF-8?Q?=E2=80=9CWilliam_Roche?= <william.roche@oracle.com>,
 pbonzini@redhat.com, richard.henderson@linaro.org, kvm@vger.kernel.org,
 qemu-devel@nongnu.org
Cc: david@redhat.com, peterx@redhat.com, Eric Auger <eric.auger@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, =?UTF-8?Q?C=C3=A9dric_Le_Goater?=
 <clg@kaod.org>, Zhenzhong Duan <zhenzhong.duan@intel.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Pierrick Bouvier <pierrick.bouvier@linaro.org>
References: <20261212215858.608765-1-william.roche@oracle.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212215858.608765-1-william.roche@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1MiBTYWx0ZWRfX3zDGe/EJL9eK
 FjfG7umKKgg7zUpp4sNOGnglScnLguDMbx5A7rvwaLvgaZEXVDgG4qrIs9Ft1xA8MZasqDiS3M+
 P8SEh9UUVtLilt/ybQ7zD/dMtx4eaR1w5cmREBMgnn9fhU6nh9nARaK2WgRX1Aq5/vztUGrqO1g
 zrvZz01zVH/ytuMF7SVncweeYfP6wXM6c00kbDHEFeQM+QLtU2OaPfVCH+W0iV3uRV1nyCrCVvQ
 1771SaXyrgMzaErPVM/LzK2Ob1bFHOWXEjNQsDSZtjpW5yzsDTztr5UFOaVIu9+B+1pQomGEUGu
 S8IUdvnGe/vOa7IpYjlvgqXYA5//cK9SRjSHFN++ssS71Cl7QrWR5BzpRTAIOc/GY72TpY5Y1Kp
 0WINDjMRTkLY68p0J1kDuiopKRY/qTGRBHPVYqLaterZ6YY1Ep+d0taVixXn+SVGE08O0MZwTyb
 O3hF5eENlCPic6VCrCg==
X-Proofpoint-GUID: 5IAz_8bM8AMZb0RODJj0idJcF0e3QkMY
X-Proofpoint-ORIG-GUID: 5IAz_8bM8AMZb0RODJj0idJcF0e3QkMY
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1e9e96 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=yPCof4ZbAAAA:8 a=UeGNllAFFQjrw74PPXgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1MiBTYWx0ZWRfXwImJbT2gJ0pG
 VEP/12jSB+4d9EcFQHjBjYbMdmTqsPECH68O906mZgWmYc20Myw0bbfXsJEHXxXS+VZ36mPWkHH
 a963LVCHUyxc3rsfwera/qamsMQ0vIk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130052
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

On 12/12/26 22:58, âWilliam Roche wrote:
> From: William Roche <william.roche@oracle.com>
> 
> Hello,
> 
> I think I have identified a possible corruption bug on the VM reset
> phase when the VM has a poisoned memory page, and I would like to
> have your feedback about it:
> 
> When the VM memory is impacted by a hardware memory error, Qemu tracks
> the poison locations, and is able to replace them with a clean memory
> page on "VM reset". In other words, if the VM is rebooted, the
> poisoned locations are replaced with new pages, calling
> kvm_unpoison_all(), so that the VM can run with its full capacity
> after the reboot.
> 
> The sequence is currently:
>   main_loop_should_exit()
>      pause_all_vcpus()
>      qemu_system_reset(reason)
>          pc_machine_reset()
>              qemu_devices_reset(reason)
>                  kvm_unpoison_all()
>                      qemu_ram_remap() for each poison entry
> 				[Discards/replaces the affected memory]
>                  resettable_cold_reset_fn(sysbus)
>                      device-tree reset traversal
>                          virtio_pci_reset()
>                              virtio_bus_reset()
>                                  virtio_reset()
>                                      virtio_set_status(vdev, 0)
> 					[backend stop]
>   
> For vhost-scsi, that backend stop path is:
>    vhost_scsi_set_status()
>          vhost_scsi_stop()
>              vhost_scsi_clear_endpoint()
>                  VHOST_SCSI_CLEAR_ENDPOINT ioctl
> 			[Kernel disconnects the endpoint
> 			 and drains outstanding I/O]
>              vhost_scsi_common_stop()
>                  vhost_dev_stop()
>   
> For kernel vhost-net backed by TAP, it is:
>    virtio_net_set_status()
>          virtio_net_vhost_status()
>              vhost_net_stop()
>                  vhost_net_stop_one() for each queue pair
>                      vhost_net_set_backend(fd = -1) for each queue
>                          VHOST_NET_SET_BACKEND ioctl
> 				[Kernel detaches and synchronizes
> 				 backend I/O]
>                      vhost_dev_stop()
> 
> As we can see, Qemu starts to pause all vcpus, so that the system is
> "suspended" while we replace the memory.
> But Some IO subsystems can continue to perform IOs even when the vCPUs
> are suspended.
> This would be the case for example with vhost_scsi and vhost_net or
> VFIO.
> 
> But we can notice an ordering issue: the devices reset callback is
> executed ater the kvm_unpoison_all() call.

I haven't looked at the patch, but this description reminded
me a similar issue Eric fixed wrt reset ordering rules in general:
https://lore.kernel.org/qemu-devel/20250218182737.76722-6-eric.auger@redhat.com/
Committed as e39e3f8b8dea (with symptoms description). It seems
a related precedent. Widening Cc list to developers involved with
Eric series.

> A pending IO operation, referencing a memory area could still be
> performed after the poisoned memory is fixed/replaced/remapped.
> So imagine the case where this pending IO would take data from the
> poisoned page location:
> 	- Before the remapping, this IO would fail (the failure
> 	  condition depends on the hardware/software stack used),
> 	- but after the remapping, the IO could be reading data from the
> 	  clean page replacing the poisoned one.
> 	  Getting its data from a valid blank page,
> 	  and leading to an IO corruption !

Note while looking at RAMBlockNotifier ("system/ramlist.h"), no
callback for remap exist so we can not notify it... Can it be an
issue with VFIO IOMMU after a reset/remap, CPU would use a new page
but DMA still access the poisoned one?

> Note that I haven't been able to create a test case showing a corruption
> with this possible race condition.
> 
> 
> The reset callback of a device stops, drains and reinitializes the
> device.
> 
> So I'm suggesting to force a drain and flush of the block I/Os before
> the page remapping only in the case where a poisoned page needs to be
> replaced. And the reinitialization, loader and ROM restoration continue
> to be performed after the memory replacement.
> 
> The attached Patch forces a vm_stop before the memory remap, takes note
> of it, and calls vm_prepare_start(false) to trigger the VM state-change
> and prepare the VM to resume with resume_all_vcpus() (only if vm_stop
> was used).
> 
> Could you please let me know what you think about this possible tiny
> race condition and more importanly if my fixing approach is correct ?
> 
> If not, would you suggest another way to protect I/Os from poisoned
> memory reset on reboot ?
> 
> Thanks in advance for your feedback.
> William.

