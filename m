Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC220606A68A
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 00:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KZ5GCLKc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PEKJRMJm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYYVS-0004YE-NA; Tue, 01 Dec 2026 19:47:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYYVR-0004Xn-EO
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 19:47:33 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYYVP-0003Hq-Rn
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 19:47:33 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1NVCJt1228104
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 00:47:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 riDl+3KOGBV8FVd2HnV3dwV0GX16fLPL4wEGp58fis4=; b=KZ5GCLKc5U4BpRju
 FG8SwDMTYTYZe2+Fe5Y9KXFAQM1VkIG4T8ngsxouYZgmbkv0DnqOdXUBVedw912n
 MgInne7MyUigsWm5cUrB26SaBL+owWsOTXqP3B8TlfJfCCX6gjf9e36PJjbd4P0w
 dzcwYYx29BMV9FWKtwm8csTace+WWT78pgMo5zUgJ0cbljF7bvoJQ/10AvaXzJED
 MBPQ0jvK0e5IG1WaC/itjG4aELD3TMTOb65b/W/GFvIP5ShDkiIVUSv7MdIsK6oo
 1PIPzJ+YXKdipaCYQpzeqN/yVNutlR+rKDfjqSEhotPv6fWZPv+NkWEhraj7q7qj
 V6pVRQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja7v3g8df-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 00:47:30 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f0467a525eso96457785ad.2
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 16:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796172449; x=1796777249; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=riDl+3KOGBV8FVd2HnV3dwV0GX16fLPL4wEGp58fis4=;
 b=PEKJRMJm/pteh0uhYVe5YpxOAQphF9i/HokiQDbIu3DSkoomuDYfn3aJ75ggXx4kjc
 /JBcM1J+CdYCyYY9Bq18fLErgMkBcPscGHNXiCQfdvYfeVXoL0Bg6o78Zxr7PklWZ8Vg
 eMIjeG3ITcozQWRM2ZktfAlByafWPbmYKM2cggL66ypHdA/e5WYWZkqG2LfAsPntD5zJ
 M7fFhy6LvSdsqa8zzr95sXMTs9RiPWSSCJAj88DPtXNWYwsu34QiQ4aCD7q2fd0u3wJG
 ZziW2rEpfCpDNn8yN3/4SuuwIl+WgPm3Sqk+3Sr6V8ZTuK9+jrzQrLxaaQ7q0Jex94za
 2Txg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796172449; x=1796777249;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=riDl+3KOGBV8FVd2HnV3dwV0GX16fLPL4wEGp58fis4=;
 b=IQ4w5pfxnEP7UeMXxu+mMnLyHrMCn4d5dpSrkbd6vzh+9dAuYpNcfXYnQWhDMcKGPO
 +2gs53CkolqHd8zk1XCXufbzrdDCRfQCK30ksHgIYBEJ1Vnq6UZ8aPawcwFbIsWDT7Xa
 Vkz2xahBKoYm9cmnIrzhJEX/8GrWmioTjZRcZBBUbGTi56YumQmUmEq6xmXuWAYIsjfX
 pYr1lCorHqSkcY4GV7UOBurvGP4J96grMiPG7X7de1HCjZO77xG3CFvDnjqmtHV2LLcs
 8d1LScxtwOotST5gAeppb68hLixV9vLR6IdKkBK+OrGbP43NYJGtHGQw00jE9ik7jjnK
 3jxA==
X-Gm-Message-State: APuU4Z/e5YjEidQUWG+VKzRlR7uro9SuBPBi3GA3zuI/cBSWi4ZRRS6p
 9IZJo2ocfkHnqHiaSgFVl1z98Aqu9Jn/bTeS+RtDj6LmD34RMmL/4VGViae8hdH9AEIecZMtmEZ
 jgF21CNu2DnKeQa6Xue+FqSLxy/TXreg5u7/d8qtvVNN6k6VhncbZcUgH0IemJi4R0w==
X-Gm-Gg: AZFdTZcyjlv0DEQLtyTVYD6pl1HoE7O7Vrgud1wBRfXJ8tQlbYp9TLhHBjcT3Ssz28S
 k7PyNmGfpBOoG6I5BcLyTDLJecQlhDneWXB9N7+Me9nc07NRGKaPSHQQbR8TVC74mo2BXnDNNR0
 QHM9YXLe8uy75ziWrkH11RvPBU1G6V7sjqqE9Eza4n49dexk2NsY8Sw0RdygzragEpsbthmFndH
 wkS4KSylnHS6jouvv/0PUyXllr2itPsYKFPqVKps1987hvM1e1jKOy2tvBq1+lyhaYCGvKmmEs6
 ZtJ8pEVFv6NOnpPHlI9Uj7z4GRisQM678qstuuzYZ5r56GLEa1Y+ryzIjM44CnovfBAVgb3gBky
 ZtWypsWHkYzhJqHOo7xHrRSUEN4GY8hE0hHiTkMmSdUE1OieTXXLNOMcOfm70H75KoDhW/xAPLw
 AX60TzqgLdHdHzNDpEadqevW68o/Mb
X-Received: by 2002:a17:902:ec8b:b0:2ed:e35b:7ef with SMTP id
 d9443c01a7336-2f03f1a4972mr392884245ad.29.1796172449121; 
 Tue, 01 Dec 2026 16:47:29 -0800 (PST)
X-Received: by 2002:a17:902:ec8b:b0:2ed:e35b:7ef with SMTP id
 d9443c01a7336-2f03f1a4972mr392884095ad.29.1796172448680; 
 Tue, 01 Dec 2026 16:47:28 -0800 (PST)
Received: from [192.168.1.169] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f070a12491sm167564945ad.8.2026.12.01.16.47.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 16:47:28 -0800 (PST)
Message-ID: <837d3535-880a-42c0-a71c-460f41bd5742@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:47:27 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] 11.2 - Build fix windows-arm64
To: qemu-devel@nongnu.org, peter.maydell@linaro.org,
 richard.henderson@linaro.org, pbonzini@redhat.com, stefanha@redhat.com
References: <20261202004603.2002932-1-pierrick.bouvier@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202004603.2002932-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=WJ7qzXsR c=1 sm=1 tr=0 ts=6b0f6aa2 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=-AnQz9JOAAAA:8 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=ADDWPjf6Pdgp38tVQ4YA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
 a=3bnadFWGKyIZm4bBUiDd:22
X-Proofpoint-GUID: bhEOMk6GOmkGsREzYx_moXRD7iPRpyHc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAwMiBTYWx0ZWRfX+To/BjUJZGZg
 qhoHGcjplgZX1Rr7gHB0vVhFZbgp83yMzYgD0gLv2cawyDUNLJbNpQCKsBbme1YA1LGss6/5I1s
 1c2+vVkmMbrrq33boII4pgsgW4XCyeA=
X-Proofpoint-ORIG-GUID: bhEOMk6GOmkGsREzYx_moXRD7iPRpyHc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAwMiBTYWx0ZWRfX2MTzcXZVeDBD
 yPFkKGuh/RbIl/JfAeMGng5uKNCpr5yoh4oDnJXMG2FfY6NFrqkRMtfxR0k/+bmt9kzak0nJSyO
 +wEQYuoZZ6KShLJZgALpEqW5oUX2ZWA0siLvifLCNKSdgTLJP5CmQlvJZrgfe3+RU+9g2cLOXJQ
 WDMVIFKu9xpKe4QKUDc8VbHrE/G7W+oxeJgavatfpB3lhA6IPwFh1L9/MDT6b83ijsaay9C0IrC
 vuFrVsDvI4EGtcrvOuBdCLXKaJFr42A4BDRum7+PTSvxTE6QH7CfcjXutVxgL6XT3sXkvakA345
 b8iiaaMxi2KCFegWsfgJSW9kV8KYndzFa/0yT5UP8P6V5IBxPFrj0CwBfxXhPqc50SSQh3lhEiX
 M0jCC3bOa9Mp/3A7po1fXh5LyAnljgm+CoUBVhhPLTFj8KZwZaCQZW/Qruy075pgBPPjEUsNpe1
 +28HQBVY54aUcWHaA0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_05,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 spamscore=0 phishscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020002
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 5:46 PM, Pierrick Bouvier wrote:
> The following changes since commit 3c061218fcf37a98c944ecb88cff56f94f5c0a43:
> 
>    Merge tag 'for-upstream' of https://repo.or.cz/qemu/kevin into staging (2026-12-01 07:34:03 -0800)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/p-b-o/qemu tags/pbouvier/pr/build_windows_arm64-20261201
> 
> for you to fetch changes up to 36dcd51bbd87168879a29620e8bbefe678d82c12:
> 
>    meson.build: windows-arm64 build fix, use _setjmpex instead of (removed) __mingw_setjmp (2026-12-01 17:45:13 -0700)
> 
> ----------------------------------------------------------------
> Changes:
> - [PATCH] meson.build: windows-arm64 build fix, (Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>)
>    Link: https://lore.kernel.org/qemu-devel/20261130221153.1182504-1-pierrick.bouvier@oss.qualcomm.com
> 
> ----------------------------------------------------------------
> Pierrick Bouvier (1):
>        meson.build: windows-arm64 build fix, use _setjmpex instead of (removed) __mingw_setjmp
> 
>   include/system/os-win32.h | 14 ++++++++------
>   meson.build               |  6 +++---
>   2 files changed, 11 insertions(+), 9 deletions(-)

The timing for this regression is a bit unfortunate, just before our 
release, but would definitely be great if we could have this for 11.2.

Regards,
Pierrick

