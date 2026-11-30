Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF5FB606A31C
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A/hT2xb5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekgAyzPn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY48l-0001xf-6m; Mon, 30 Nov 2026 11:22:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY48Z-0001xP-CE
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:21:55 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xY48W-0005Cc-7t
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 11:21:54 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFk49i3851863
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:21:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 b1mpAWpxmXYMqZxtfgwXzgiAbilZB10Sc8V+tmUNwNs=; b=A/hT2xb5PO4N8yYS
 XuJUojz2Cjlz4YIvIeiGCL1U4zrD6hWG9Xw6QY1DzuJkxXnBV8m/ZrZn/YVfsPub
 PxAknz3BVSJHcyF9rODHXidR5PKK8CHijOfmtsXvTkl+aId6iQAUmpHgpk/2PK9a
 AgkzZyOx0ll2J6dBmD08lqye1bnFFWgpxkc5qggfbRZZT+eWItzIlCfqr7RJDBlU
 0u4Ho+cstuad+ZIKAVuyCI5a4MHd8BKnlhvOGSYhLgrP56Acfwivwxi4s+49q7jh
 TB1cNHfWf/SgKRE1rspdgW0oJr+O1TyOVzezpN7dsYX3q+ZyssLj0nmIRw0eKGIY
 wBRouQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpjn37-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 16:21:49 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b2fb1f981fso132890077b3.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 08:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796055709; x=1796660509; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=b1mpAWpxmXYMqZxtfgwXzgiAbilZB10Sc8V+tmUNwNs=;
 b=ekgAyzPnYUiGuij+PkVaXISd9pez6XTVpoL8W6uUiM5FpWS619nJAgxO5zHuSbnPYv
 24/bUCRUEztVHU9+CfXGQXPgrfFOp8vcaH0vl1XGG4iJ6L0LctRL+6+bhSxiRb7nEh1X
 /xlNIXEC9CEMDRd7n3UfZ1Q7VK7bRCa3tenDJfxo3nvnn3rPnKE73btH0gbA/pgTeGJH
 QLu26wKlNwdGzjdjFFVEyhPclmKAr3uxrMG2ZIpipDpwsSx9WCH+q9RA/QGpR5GNKUTh
 6LU/OmFU39YcIcjF1KpQT4NxrxpkefkfyjS+lxSHsGtYkcazMWkjTxb5khl6o6t+PqEZ
 3HMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796055709; x=1796660509;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b1mpAWpxmXYMqZxtfgwXzgiAbilZB10Sc8V+tmUNwNs=;
 b=cdBkLZJvdHltCxELIor12sCAPyCuMN/LKCRHBhpWp5YBwsjTjCsfoxYRE9aCr3tTVk
 KvckLsqlGnxhFV/KRtk8mZi7pviTjciFNZJ+hLPtonZgDnswpUoumk9AwXaRD60jVDlm
 XttT/R+vew64eN95a3MU+090GLjxJMh2daGzWqCal3PNawSKBy5V0z2hkYKCkwjBE8hZ
 mhyVWzVPSF0yoUSyNhx3D5omFrwWgfD7ev5tDoabeziiJDBKymjXUSYYKJKCPNA1/NvJ
 3uoRVIoSjRAjeN1mXcO3OFPVjQvkxNK1qQvAWfOy5CIQBJqsmXdgh3DJ6/i14ErpKE5U
 n6Vg==
X-Forwarded-Encrypted: i=1;
 AL+hErHqsSFMSBMix4vS5T2Bs4R3w51I/GZaQ31/mVvV7bP0ls1W2xdJf+cK5AbHrYXKXlRYyVyx4sFm1Gmb@nongnu.org
X-Gm-Message-State: APuU4Z/Fsuo6FVtIbR4Xp7DacVuC2PQ00PrBcu4GE0lLJJB7XIyvSLFH
 owPizf334/deazVeJJEffsb75T+paV+Pw/2QnCC23Nf6YKYSrHThKj2p7JciItjnBcgjIIpIWDd
 GT9H+Rsaz66HI2OqqwcaQTozY9NlL3q2lXjCfXB13Y5KfjRyKbeXOgnnQfw==
X-Gm-Gg: AZFdTZfIOjYSAmISi1G7JwgnWMbQAkuVU0ImxhaQ8BQmcV+/JMwp/43vX1ci1/wE3O9
 dU29ZrUqCD2ykOxtCz2cQdgBhmJP+ojVdax2ynVgJljhYnFFOKJEb/dz5oF1ReM31fsSeEMfgIp
 IJsTM8tPhPA8dgf8im+6HWKPwqicHv5iDimhk8rB92oAqx6+0HULNh8YT+Lnp3UNJFIOGjr5U23
 JYbmc0ND5ZyE4/PedggOLfhL2J6YGZhjIOHWzQUdVyX8S7MKCxISSQA2594aGsZFo2F6jftRgA9
 iqc1G4Lm5XDMwjuresmOvhoHkeNOTDwOBRi3/TFtCf/MYk084Ottd6Ufa98qXdX8icFQhxQPBCL
 qh4xntAQNNHjKByiZwEngMNV9OQT5CKYPqyddrYfOARv0rqOwJ0eyuz/88XymHWxmrLSN2pPLaQ
 8AssFnBcz4Q141iBT7DS/ECrYELVfo9+f2UB4RUw==
X-Received: by 2002:a53:bb4a:0:b0:67d:b7ed:26fd with SMTP id
 956f58d0204a3-67df44aa3d5mr11807239d50.106.1796055708645; 
 Mon, 30 Nov 2026 08:21:48 -0800 (PST)
X-Received: by 2002:a53:bb4a:0:b0:67d:b7ed:26fd with SMTP id
 956f58d0204a3-67df44aa3d5mr11807182d50.106.1796055708082; 
 Mon, 30 Nov 2026 08:21:48 -0800 (PST)
Received: from [10.222.168.147] (Global_NAT1_IAD_FW.qualcomm.com.
 [129.46.232.65]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-921347966desm295805396d6.3.2026.11.30.08.21.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:21:47 -0800 (PST)
Message-ID: <dcaca27b-bfeb-4a08-92d9-7f59e6b3ba7c@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:21:46 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 3/6] tests/functional: update to newer sunxi kernel package
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Thomas Huth <thuth@redhat.com>
References: <20261123170050.4166517-1-berrange@redhat.com>
 <20261123170050.4166517-4-berrange@redhat.com>
Content-Language: en-US
From: Brian Cain <brian.cain@oss.qualcomm.com>
In-Reply-To: <20261123170050.4166517-4-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: qBseAknpts2A3jmzOArbNBtwF1KwlgnW
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0da29d cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=qsnOFFJyAAAA:8 a=NEAV23lmAAAA:8 a=20KFwNOVAAAA:8 a=_B3joyGlkwnF7FSGDrAA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22
 a=XyjvrzS8eiKZ9-X2-Dxq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX8n2WbdHE/+1/
 wxGx/9ZmccGhYZXbLz/yv7yKAwllLE6Y2TIJTaZvi+ZBpjCiwXOdCf7BHFxRrDoIODiU9iN4nQJ
 YQj4WVOBJ+Q40V/pQFRaYD0gEbggVDY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NSBTYWx0ZWRfX+9+hMaNSRGWK
 H7wSJk9nPyXg+HMMFyvzdL1CzrDlXAIJC5V4ebnuJC2q81FgS/QWoCw9DCFKUaubo5Kw+heXaCl
 jEMsTDoQ/KxZltk+XaRmcxtT5qKwhcDZ/YgFnkLnmKzgmDvyXgzkX2WKpopO39djHZPeKXAFIFr
 ePTQpq83TweG+btJl8dmT91ddJcmZdojeJBUOTJTBqZ4fQoVbcb30kkwwu66wUChXmtRDuDfNOe
 a9FJ6hsndEUnKcYD4t2mI+KVe1kTJrLnF3s150ZqxMDetGI/d4oIx+kxbBs2dO6YrNgEkTM+5tu
 LsYhixkIQpB3rmWPDN7twUtNHISUQtuHw9pm970tPydMktYcRWf5g1S7c1ssoowB6yhAgTruE/n
 7VSSdoqQUJvmh+06LZnHnIeG+6fuvOL89WXSAazRRHyScSw5RB3UQASWvjAuww9JQZ8JfyBF0bG
 vVOcgi3h4Rx3DcchF+g==
X-Proofpoint-GUID: qBseAknpts2A3jmzOArbNBtwF1KwlgnW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300065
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


On 11/23/2026 11:00 AM, Daniel P. Berrangé wrote:
> The version we currently reference has been deleted from the
> the apt.armbian.com host. 6.6.44 is the next oldest build
> that is available.

This seems to be failing with 404 now - presumably the new image has 
also been deleted?  Can we ask the armbian project to "pin" some binaries?


Should we skip the tests until we find a more stable location?


>
> Reviewed-by: Thomas Huth <thuth@redhat.com>
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>   tests/functional/arm/test_bpim2u.py     | 19 ++++++++++---------
>   tests/functional/arm/test_cubieboard.py | 15 ++++++++-------
>   tests/functional/arm/test_orangepi.py   | 19 ++++++++++---------
>   tests/functional/arm/test_replay.py     | 12 ++++++------
>   4 files changed, 34 insertions(+), 31 deletions(-)
>
> diff --git a/tests/functional/arm/test_bpim2u.py b/tests/functional/arm/test_bpim2u.py
> index 9192a2fbec4..e6fd80ae9d0 100755
> --- a/tests/functional/arm/test_bpim2u.py
> +++ b/tests/functional/arm/test_bpim2u.py
> @@ -14,9 +14,10 @@
>   class BananaPiMachine(LinuxKernelTest):
>   
>       ASSET_DEB = Asset(
> -        ('https://apt.armbian.com/pool/main/l/linux-6.6.16/'
> -         'linux-image-current-sunxi_24.2.1_armhf__6.6.16-Seb3e-D6b4a-P2359-Ce96bHfe66-HK01ba-V014b-B067e-R448a.deb'),
> -        '3d968c15b121ede871dce49d13ee7644d6f74b6b121b84c9a40f51b0c80d6d22')
> +        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
> +         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
> +         'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
> +        'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78')
>   
>       ASSET_INITRD = Asset(
>           ('https://github.com/groeck/linux-build-test/raw/'
> @@ -37,8 +38,8 @@ class BananaPiMachine(LinuxKernelTest):
>       def test_arm_bpim2u(self):
>           self.set_machine('bpim2u')
>           kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/'
> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/'
>                       'sun8i-r40-bananapi-m2-ultra.dtb')
>           dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
>   
> @@ -56,8 +57,8 @@ def test_arm_bpim2u(self):
>       def test_arm_bpim2u_initrd(self):
>           self.set_machine('bpim2u')
>           kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/'
> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/'
>                       'sun8i-r40-bananapi-m2-ultra.dtb')
>           dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
>           initrd_path = self.uncompress(self.ASSET_INITRD)
> @@ -89,8 +90,8 @@ def test_arm_bpim2u_gmac(self):
>   
>           deb_path = self.ASSET_DEB.fetch()
>           kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/'
> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/'
>                       'sun8i-r40-bananapi-m2-ultra.dtb')
>           dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
>           rootfs_path = self.uncompress(self.ASSET_ROOTFS)
> diff --git a/tests/functional/arm/test_cubieboard.py b/tests/functional/arm/test_cubieboard.py
> index b536c2f77a0..eeafc26f90d 100755
> --- a/tests/functional/arm/test_cubieboard.py
> +++ b/tests/functional/arm/test_cubieboard.py
> @@ -13,9 +13,10 @@
>   class CubieboardMachine(LinuxKernelTest):
>   
>       ASSET_DEB = Asset(
> -        ('https://apt.armbian.com/pool/main/l/linux-6.6.16/'
> -         'linux-image-current-sunxi_24.2.1_armhf__6.6.16-Seb3e-D6b4a-P2359-Ce96bHfe66-HK01ba-V014b-B067e-R448a.deb'),
> -        '3d968c15b121ede871dce49d13ee7644d6f74b6b121b84c9a40f51b0c80d6d22')
> +        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
> +         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
> +         'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
> +        'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78')
>   
>       ASSET_INITRD = Asset(
>           ('https://github.com/groeck/linux-build-test/raw/'
> @@ -37,8 +38,8 @@ class CubieboardMachine(LinuxKernelTest):
>       def test_arm_cubieboard_initrd(self):
>           self.set_machine('cubieboard')
>           kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/' +
> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>                       'sun4i-a10-cubieboard.dtb')
>           dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
>           initrd_path = self.uncompress(self.ASSET_INITRD)
> @@ -68,8 +69,8 @@ def test_arm_cubieboard_initrd(self):
>       def test_arm_cubieboard_sata(self):
>           self.set_machine('cubieboard')
>           kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/' +
> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>                       'sun4i-a10-cubieboard.dtb')
>           dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
>   
> diff --git a/tests/functional/arm/test_orangepi.py b/tests/functional/arm/test_orangepi.py
> index 09780236553..c9cfdbd67aa 100755
> --- a/tests/functional/arm/test_orangepi.py
> +++ b/tests/functional/arm/test_orangepi.py
> @@ -16,9 +16,10 @@
>   class OrangePiMachine(LinuxKernelTest):
>   
>       ASSET_DEB = Asset(
> -        ('https://apt.armbian.com/pool/main/l/linux-6.6.16/'
> -         'linux-image-current-sunxi_24.2.1_armhf__6.6.16-Seb3e-D6b4a-P2359-Ce96bHfe66-HK01ba-V014b-B067e-R448a.deb'),
> -        '3d968c15b121ede871dce49d13ee7644d6f74b6b121b84c9a40f51b0c80d6d22')
> +        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
> +         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
> +         'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
> +        'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78')
>   
>       ASSET_INITRD = Asset(
>           ('https://github.com/groeck/linux-build-test/raw/'
> @@ -49,8 +50,8 @@ class OrangePiMachine(LinuxKernelTest):
>       def test_arm_orangepi(self):
>           self.set_machine('orangepi-pc')
>           kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/' +
> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>                       'sun8i-h3-orangepi-pc.dtb')
>           dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
>   
> @@ -68,8 +69,8 @@ def test_arm_orangepi(self):
>       def test_arm_orangepi_initrd(self):
>           self.set_machine('orangepi-pc')
>           kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/' +
> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>                       'sun8i-h3-orangepi-pc.dtb')
>           dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
>           initrd_path = self.uncompress(self.ASSET_INITRD)
> @@ -99,8 +100,8 @@ def test_arm_orangepi_sd(self):
>           self.set_machine('orangepi-pc')
>           self.require_netdev('user')
>           kernel_path = self.archive_extract(
> -            self.ASSET_DEB, member='boot/vmlinuz-6.6.16-current-sunxi')
> -        dtb_path = ('usr/lib/linux-image-6.6.16-current-sunxi/' +
> +            self.ASSET_DEB, member='boot/vmlinuz-6.6.44-current-sunxi')
> +        dtb_path = ('usr/lib/linux-image-6.6.44-current-sunxi/' +
>                       'sun8i-h3-orangepi-pc.dtb')
>           dtb_path = self.archive_extract(self.ASSET_DEB, member=dtb_path)
>           rootfs_path = self.uncompress(self.ASSET_ROOTFS)
> diff --git a/tests/functional/arm/test_replay.py b/tests/functional/arm/test_replay.py
> index e002e6a2647..ee61f475930 100755
> --- a/tests/functional/arm/test_replay.py
> +++ b/tests/functional/arm/test_replay.py
> @@ -24,10 +24,10 @@ def test_virt(self):
>           self.run_rr(kernel_path, kernel_command_line, console_pattern, shift=1)
>   
>       ASSET_CUBIE_KERNEL = Asset(
> -        ('https://apt.armbian.com/pool/main/l/linux-6.6.16/'
> -         'linux-image-current-sunxi_24.2.1_armhf_'
> -         '_6.6.16-Seb3e-D6b4a-P2359-Ce96bHfe66-HK01ba-V014b-B067e-R448a.deb'),
> -        '3d968c15b121ede871dce49d13ee7644d6f74b6b121b84c9a40f51b0c80d6d22')
> +        ('https://apt.armbian.com/pool/main/l/linux-6.6.44/'
> +         'linux-image-current-sunxi_24.8.2_armhf__6.6.44-'
> +         'S7213-D53de-P4ceb-C697eH5c21-HK01ba-V014b-B58e9-R448a.deb'),
> +        'd960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78')
>   
>       ASSET_CUBIE_INITRD = Asset(
>           ('https://github.com/groeck/linux-build-test/raw/'
> @@ -37,9 +37,9 @@ def test_virt(self):
>       def test_cubieboard(self):
>           self.set_machine('cubieboard')
>           kernel_path = self.archive_extract(self.ASSET_CUBIE_KERNEL,
> -            member='boot/vmlinuz-6.6.16-current-sunxi')
> +            member='boot/vmlinuz-6.6.44-current-sunxi')
>           dtb_path = self.archive_extract(self.ASSET_CUBIE_KERNEL,
> -            member='usr/lib/linux-image-6.6.16-current-sunxi/sun4i-a10-cubieboard.dtb')
> +            member='usr/lib/linux-image-6.6.44-current-sunxi/sun4i-a10-cubieboard.dtb')
>           initrd_path = self.uncompress(self.ASSET_CUBIE_INITRD)
>   
>           kernel_command_line = (self.KERNEL_COMMON_COMMAND_LINE +

