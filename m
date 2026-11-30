Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1B8606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ONJiopNO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XuUIFOuZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY4Pq-0000Qx-Eg; Mon, 30 Nov 2026 11:39:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY4Pn-0000Oh-Rm
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:39:43 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY4Pl-0006bn-8x
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:39:43 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFkApD3209174
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:39:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 IDtaq52enkKBGiM44c8px1H86xriYsAaODMt5kJmQkA=; b=ONJiopNOr+ax9nEj
 3C+oxaVwf18k/BlhDZdYEghjHHVtXIg0jsVI4dTgE7gOPt5P0DqDIINhxvkBIz8g
 wO5FaGWkk62w+GfJr0UaZZMlSq7nVMplKvyXnJmnRcAOXwkLb/NdxBQZyP6ECF+W
 WEoTJZge1oAsSswGz0WMNvnxFryQyF9e8qVzcMsLlMrWhG5Di6JES1ABT0q8qg8w
 FL26z7GJdDQCVJ32+4qMTtTcBhsCldEAnw9q1PrBkDbXUp1KSztfofrut5GLCdpr
 pAGDG3f6f4DZMr/Rk1NM9znTk9H9zLKwGtjHb6ths+PBb5Tebm5LPhyHD4ulVrSF
 cWz0oQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ssrn-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:39:38 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b56c696405so1870812c88.1
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 08:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796056778; x=1796661578; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IDtaq52enkKBGiM44c8px1H86xriYsAaODMt5kJmQkA=;
 b=XuUIFOuZplqG0vlVhX5sXOgydYYBNv/jkVScin1HUJlS/dKM4ZPYT0N03aALZDbB3Z
 b4diMQyyRGv1U9doS3BIW533di0sVwzLl4C6SVtMVGtAZLW75Lx7R2Oa9Fofku6pDBRL
 yPBuyzAZ+XhbK+uku3QsASVAfv4j14dl3RnzidbOBWJQnk6D8H5gT57Ft+ba7hOSrb5A
 UIHeKnWeBikyxysfoQ8aQc9/K68GMLWEzqonyswsQe45y2yqlEHp02L+o/7l/SXtJ06s
 TX0OFC5boOv50wWhNvRpCt97c+QbMQekB9aD2okLrjnA0I3JlXaZF+LptKjgAUBKz66g
 z25Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796056778; x=1796661578;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:cc:to:from:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IDtaq52enkKBGiM44c8px1H86xriYsAaODMt5kJmQkA=;
 b=cpdWCt3+gV7l6Q01haogFr7nLZPw11Q6MDasa2z6ygbh5ztZ3MN+6cZukb6UO9HSYp
 XWYYAHDZ/6j474Y1vuhzHFfXQkpuGbMuK12xS/VAwvBW0W2yopic58H5LKxFK780ZsDI
 lCNgJBpl7FH5I4z1Q8rHBUpDazC2s7xPfvToT/2Xzm8SKnGjw9+NMaLhP9aGoPMnViKu
 0D+9npYWKTyQQQCAo25q8OdOwIs84oI5W9lLWqt5A9aLjzoQzKufFK4qPH6Gez2RdDNi
 2MJ08+36+I5gMe+ilkuWYtgqM3bDMxTKksYBoMby/NCz9KSdPxJqhFOZnw0GS1Zo0cg7
 +f3w==
X-Forwarded-Encrypted: i=1;
 AL+hErHNkvBzaTn3TDjgfBA4q3UYNdLHuO99zBoegibjBQDE42M15kZBSPWXq7rW77NTvSBpCovlWtkM60mC@nongnu.org
X-Gm-Message-State: APuU4Z+dXrsXvQnaEn+bEc0abjSWC0gVVdT01rqi0Nju8mkBql60Uu+G
 W6Crzzsa8u8lVlHZMx1CXAaZbfydzUqPxmdjS5ROsKfMSS6qQtxVR9T6NpPTJOjulZs/ML4xWAY
 CAp9ghgcGP+xi3MkHxpNp1zumB/9r//UW6zrly+rseGSGEAlLFT3Rgo007xTbZQXHdw==
X-Gm-Gg: AZFdTZeWpAgn+hZewkrqspGnfQU3KFjf5G1w0kb6T03HNHHzX/1ZfVScG/xHhmvXmWo
 +KYhZ0MQDWjjKx93QGKHakD5JZDpn7QFb6hiyfYrYMMJQ1fYObegiSRXFnIG9Z4qG64Wvt3wbbf
 uI39S+6DbEotiLh7E8O3w9+Kn5FxobgrGU4sXRYrg9XFFA7IhpBokUZppPywxiEOpR5y1Jdzve2
 Qkvgll20A33mziF1VuUTfVVy9KPrHg/q4phzbU+l+GykGAbYDGZE2yJf/LSbflZWTQa1cmipHY5
 9rgbbuIxsbTFB7DSpVBBgg8mGMT0pivwrFoJlHUFt6gGQeGWagOn17GKbN0CgotyLiT0chF4Q7h
 qClbPKfydqeTyS2eDJhAJFvyIdg60Dt4epfbYnSV9ZYpvBtUepBAwbAW4z3Q8x4qqck62c2OvZ8
 EVU2OR6vWTNGK7dkSaLoSJ0beFrkCUtSSwDZkXfw==
X-Received: by 2002:a05:701a:844d:10b0:1b5:888a:a1ab with SMTP id
 a92af1059eb24-1b5888aa35bmr18985816c88.15.1796056777609; 
 Mon, 30 Nov 2026 08:39:37 -0800 (PST)
X-Received: by 2002:a05:690e:190a:b0:67d:ebad:8c79 with SMTP id
 956f58d0204a3-67df43cd1damr15825913d50.26.1796056280991; 
 Mon, 30 Nov 2026 08:31:20 -0800 (PST)
Received: from [10.222.168.147] (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921349d2322sm303498186d6.19.2026.11.30.08.31.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:31:20 -0800 (PST)
Message-ID: <42cc8575-75e0-4776-9d58-eb939203fae6@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:31:19 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 3/6] tests/functional: update to newer sunxi kernel package
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Thomas Huth <thuth@redhat.com>
References: <20261123170050.4166517-1-berrange@redhat.com>
 <20261123170050.4166517-4-berrange@redhat.com>
 <dcaca27b-bfeb-4a08-92d9-7f59e6b3ba7c@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <dcaca27b-bfeb-4a08-92d9-7f59e6b3ba7c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Mfb5bmMSTuoa2Z_6lkxVMNcdFo9m4me8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NiBTYWx0ZWRfX2UYKptAbftIZ
 OYw1qltkkKpoAUbqkcpsRI1JW20kQ06dTMuzdKIJWcs3xzfxOm6T9Sn2rAQ8jfLDzOLWClXYEd9
 7kwkZdQyv+Dlt7zzUlJRJ8Rbh0GTjBE=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0da6ca cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=qsnOFFJyAAAA:8 a=NEAV23lmAAAA:8
 a=20KFwNOVAAAA:8 a=5cWirD77fXSWRxkfDqMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=XyjvrzS8eiKZ9-X2-Dxq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NiBTYWx0ZWRfX3wjMjLSdYQ39
 ey3Hupm0CFY5M1uhEadLXnnvwgFk3i82y4oCHaEX1p2JaxuWVM7NKFpTOkPK2SpBksT/xo+3hlH
 K6cX3n9my7lFFes4uqumLDSF/BQk19QGQbknquZTYp8N5ffzD1q8S93BcoTk297Y6xQtFkRcIPd
 zGIwaimec+VDIpB1bRxHOnGN2qssAtrDwxvtMfP98NvBKnC0j+SkR0tIvo5f0K0SjVlaZ199Uwt
 yF56JnO5JSKk8cWzmT4dpoXKhTJvkAX2OTieU8jwz7GGSG7li4q5aL1zoMHdFZC/qbx7f0OqOAS
 KVLpqIi55Jigqs4u/NwP7h85OortJgPttFF3qk9Hm3rh65uaDepPbNMxwSQ8JPdKOPimELaHpfj
 mDIUZc/FH1DZSC9I3smTKKD9W26NpQKt41tZXyP+le4j1NCh03u5Zk0vmSEhcLrG0aLdqsSNkim
 anDmVlIxbtgzxX+MCWQ==
X-Proofpoint-ORIG-GUID: Mfb5bmMSTuoa2Z_6lkxVMNcdFo9m4me8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300066
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/30/2026 10:21 AM, Brian Cain wrote:
>
> On 11/23/2026 11:00 AM, Daniel P. Berrangé wrote:
>> The version we currently reference has been deleted from the
>> the apt.armbian.com host. 6.6.44 is the next oldest build
>> that is available.
>
> This seems to be failing with 404 now - presumably the new image has 
> also been deleted?  Can we ask the armbian project to "pin" some 
> binaries?
>
>
> Should we skip the tests until we find a more stable location?

Not sure what the right way to handle it is.  But just in case it turns 
out we want to skip them - I sent a patch:

https://lore.kernel.org/qemu-devel/20261130162700.3580719-1-brian.cain@oss.qualcomm.com/


>
>
>>
>> Reviewed-by: Thomas Huth <thuth@redhat.com>
>> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
>> ---
>>   tests/functional/arm/test_bpim2u.py     | 19 ++++++++++---------
>>   tests/functional/arm/test_cubieboard.py | 15 ++++++++-------
>>   tests/functional/arm/test_orangepi.py   | 19 ++++++++++---------
>>   tests/functional/arm/test_replay.py     | 12 ++++++------
>>   4 files changed, 34 insertions(+), 31 deletions(-)
>>
>> diff --git a/tests/functional/arm/test_bpim2u.py 
>> b/tests/functional/arm/test_bpim2u.py
>> index 9192a2fbec4..e6fd80ae9d0 100755
>> --- a/tests/functional/arm/test_bpim2u.py
>> +++ b/tests/functional/arm/test_bpim2u.py
>> @@ -14,9 +14,10 @@
>>   class BananaPiMachine(LinuxKernelTest):
>>         ASSET_DEB = Asset(
>> -        ('https://apt.armbian.com/pool/main/l/linux-6.6.16/'
>> - 
>> 'linux-image-current-sunxi_24.2.1_armhf__6.6.16-Seb3e-D6b4a-P2359-Ce96bHfe66-HK01ba-V014b-B067e-R448a.deb'),
>> - '3d968c15b121ede871dce49d13ee7644d6f74b6b121b84c9a40f51b0c80d6d22')
>> +        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>> +         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>> + 'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
>> + 'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78')
>>         ASSET_INITRD = Asset(
>>           ('https://github.com/groeck/linux-build-test/raw/'
>> @@ -37,8 +38,8 @@ class BananaPiMachine(LinuxKernelTest):
>>       def test_arm_bpim2u(self):
>>           self.set_machine('bpim2u')
>>           kernel_path = self.archive_extract(
>> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
>> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/'
>> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/'
>>                       'sun8i-r40-bananapi-m2-ultra.dtb')
>>           dtb_path = self.archive_extract(self.ASSET_DEB, 
>> member=dtb_path)
>>   @@ -56,8 +57,8 @@ def test_arm_bpim2u(self):
>>       def test_arm_bpim2u_initrd(self):
>>           self.set_machine('bpim2u')
>>           kernel_path = self.archive_extract(
>> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
>> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/'
>> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/'
>>                       'sun8i-r40-bananapi-m2-ultra.dtb')
>>           dtb_path = self.archive_extract(self.ASSET_DEB, 
>> member=dtb_path)
>>           initrd_path = self.uncompress(self.ASSET_INITRD)
>> @@ -89,8 +90,8 @@ def test_arm_bpim2u_gmac(self):
>>             deb_path = self.ASSET_DEB.fetch()
>>           kernel_path = self.archive_extract(
>> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
>> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/'
>> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/'
>>                       'sun8i-r40-bananapi-m2-ultra.dtb')
>>           dtb_path = self.archive_extract(self.ASSET_DEB, 
>> member=dtb_path)
>>           rootfs_path = self.uncompress(self.ASSET_ROOTFS)
>> diff --git a/tests/functional/arm/test_cubieboard.py 
>> b/tests/functional/arm/test_cubieboard.py
>> index b536c2f77a0..eeafc26f90d 100755
>> --- a/tests/functional/arm/test_cubieboard.py
>> +++ b/tests/functional/arm/test_cubieboard.py
>> @@ -13,9 +13,10 @@
>>   class CubieboardMachine(LinuxKernelTest):
>>         ASSET_DEB = Asset(
>> -        ('https://apt.armbian.com/pool/main/l/linux-6.6.16/'
>> - 
>> 'linux-image-current-sunxi_24.2.1_armhf__6.6.16-Seb3e-D6b4a-P2359-Ce96bHfe66-HK01ba-V014b-B067e-R448a.deb'),
>> - '3d968c15b121ede871dce49d13ee7644d6f74b6b121b84c9a40f51b0c80d6d22')
>> +        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>> +         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>> + 'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
>> + 'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78')
>>         ASSET_INITRD = Asset(
>>           ('https://github.com/groeck/linux-build-test/raw/'
>> @@ -37,8 +38,8 @@ class CubieboardMachine(LinuxKernelTest):
>>       def test_arm_cubieboard_initrd(self):
>>           self.set_machine('cubieboard')
>>           kernel_path = self.archive_extract(
>> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
>> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/' +
>> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                       'sun4i-a10-cubieboard.dtb')
>>           dtb_path = self.archive_extract(self.ASSET_DEB, 
>> member=dtb_path)
>>           initrd_path = self.uncompress(self.ASSET_INITRD)
>> @@ -68,8 +69,8 @@ def test_arm_cubieboard_initrd(self):
>>       def test_arm_cubieboard_sata(self):
>>           self.set_machine('cubieboard')
>>           kernel_path = self.archive_extract(
>> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
>> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/' +
>> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                       'sun4i-a10-cubieboard.dtb')
>>           dtb_path = self.archive_extract(self.ASSET_DEB, 
>> member=dtb_path)
>>   diff --git a/tests/functional/arm/test_orangepi.py 
>> b/tests/functional/arm/test_orangepi.py
>> index 09780236553..c9cfdbd67aa 100755
>> --- a/tests/functional/arm/test_orangepi.py
>> +++ b/tests/functional/arm/test_orangepi.py
>> @@ -16,9 +16,10 @@
>>   class OrangePiMachine(LinuxKernelTest):
>>         ASSET_DEB = Asset(
>> -        ('https://apt.armbian.com/pool/main/l/linux-6.6.16/'
>> - 
>> 'linux-image-current-sunxi_24.2.1_armhf__6.6.16-Seb3e-D6b4a-P2359-Ce96bHfe66-HK01ba-V014b-B067e-R448a.deb'),
>> - '3d968c15b121ede871dce49d13ee7644d6f74b6b121b84c9a40f51b0c80d6d22')
>> +        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>> +         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>> + 'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
>> + 'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78')
>>         ASSET_INITRD = Asset(
>>           ('https://github.com/groeck/linux-build-test/raw/'
>> @@ -49,8 +50,8 @@ class OrangePiMachine(LinuxKernelTest):
>>       def test_arm_orangepi(self):
>>           self.set_machine('orangepi-pc')
>>           kernel_path = self.archive_extract(
>> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
>> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/' +
>> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                       'sun8i-h3-orangepi-pc.dtb')
>>           dtb_path = self.archive_extract(self.ASSET_DEB, 
>> member=dtb_path)
>>   @@ -68,8 +69,8 @@ def test_arm_orangepi(self):
>>       def test_arm_orangepi_initrd(self):
>>           self.set_machine('orangepi-pc')
>>           kernel_path = self.archive_extract(
>> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
>> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/' +
>> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                       'sun8i-h3-orangepi-pc.dtb')
>>           dtb_path = self.archive_extract(self.ASSET_DEB, 
>> member=dtb_path)
>>           initrd_path = self.uncompress(self.ASSET_INITRD)
>> @@ -99,8 +100,8 @@ def test_arm_orangepi_sd(self):
>>           self.set_machine('orangepi-pc')
>>           self.require_netdev('user')
>>           kernel_path = self.archive_extract(
>> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
>> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/' +
>> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
>> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>>                       'sun8i-h3-orangepi-pc.dtb')
>>           dtb_path = self.archive_extract(self.ASSET_DEB, 
>> member=dtb_path)
>>           rootfs_path = self.uncompress(self.ASSET_ROOTFS)
>> diff --git a/tests/functional/arm/test_replay.py 
>> b/tests/functional/arm/test_replay.py
>> index e002e6a2647..ee61f475930 100755
>> --- a/tests/functional/arm/test_replay.py
>> +++ b/tests/functional/arm/test_replay.py
>> @@ -24,10 +24,10 @@ def test_virt(self):
>>           self.run_rr(kernel_path, kernel_command_line, 
>> console_pattern, shift=1)
>>         ASSET_CUBIE_KERNEL = Asset(
>> -        ('https://apt.armbian.com/pool/main/l/linux-6.6.16/'
>> -         'linux-image-current-sunxi_24.2.1_armhf_'
>> - '_6.6.16-Seb3e-D6b4a-P2359-Ce96bHfe66-HK01ba-V014b-B067e-R448a.deb'),
>> - '3d968c15b121ede871dce49d13ee7644d6f74b6b121b84c9a40f51b0c80d6d22')
>> +        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
>> +         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
>> + 'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
>> + 'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78')
>>         ASSET_CUBIE_INITRD = Asset(
>>           ('https://github.com/groeck/linux-build-test/raw/'
>> @@ -37,9 +37,9 @@ def test_virt(self):
>>       def test_cubieboard(self):
>>           self.set_machine('cubieboard')
>>           kernel_path = self.archive_extract(self.ASSET_CUBIE_KERNEL,
>> -            member='boot/vmlinuz-6.6.16-current-sunxi')
>> +            member='boot/vmlinuz-6.6.44-current-sunxi')
>>           dtb_path = self.archive_extract(self.ASSET_CUBIE_KERNEL,
>> - 
>> member='usr/lib/linux-image-6.6.16-current-sunxi/sun4i-a10-cubieboard.dtb')
>> + 
>> member='usr/lib/linux-image-6.6.44-current-sunxi/sun4i-a10-cubieboard.dtb')
>>           initrd_path = self.uncompress(self.ASSET_CUBIE_INITRD)
>>             kernel_command_line = (self.KERNEL_COMMON_COMMAND_LINE +

