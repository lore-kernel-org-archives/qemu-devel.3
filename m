Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD91606A31A
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HxtGlxUl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H3PpKCGp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbQLq-0005zT-Uj; Wed, 09 Dec 2026 17:41:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbQLl-0005ye-AZ
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 17:41:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbQLi-0007Xx-AA
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 17:41:24 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9JJe021658547
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 22:41:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 BH8rcDgS760RGoXC8rOo+FHbzmaXlnmVzIhOQzB65ko=; b=HxtGlxUlQDTDnGqS
 1bAz0BPpdJTcVbKxmL/87Y3FejEwCxQHuAkUO/tVAnOGmiCtF0sI1HmeRE/Mgld/
 ZAxkqwj0DuP2k6dAU8PQ3+XK6qKbkJsMR2rR2uPj8e7RyJ+9LPHzuDAtAKCohhmy
 FKQ+xBAwBnOSo1Hw1PoKDaphNGOmk33opkHx8ElBURI9G90C77IBUBpt6KJA1E5Q
 SaFytClghLOuEk43+Pumh3NMEk5hQvRe/zu5Ri9RUrnmEfx7Cs2OmizCfJUiENVK
 Fz0oxRir0EqKjyGCVX5ZjrCn0grZEJfe6799X62Mx0XerAGulxzjtNxHNRM1qK7Q
 zekJYw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xva4py-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 22:41:20 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-384c78aa0dbso1737039eec.0
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 14:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796856079; x=1797460879; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BH8rcDgS760RGoXC8rOo+FHbzmaXlnmVzIhOQzB65ko=;
 b=H3PpKCGpBu1KYlrv/y8vqFvpOl6J/tAF9GEVjXgB13pnZf2l6LlwCnX9RJTze9aEby
 wxDG8IVi7lRvjJj6g9TnLSa0kXC9TqTNUTu89XsMVvS7DbcjYBicoIGwjgjZoG1Hhj6D
 zRUXw0E9bCB+bpUYmjWdUo1w6Z+FS44e8CGmxcUALu7w8493S36gRIGD9P2tzGfOkU3f
 /2tVPBrUJ86+9b8cD12W56qOUg9eXHUhs0KUgxq5LTaBvsEVXqWkqAY7LY3OCwL+amZ/
 sh5yU0wqH5NdHQca5BKJTC+gCYg4CgcXmodh8fOLvOE2q31lgvxJukDu8TLQCkyuJRp2
 vQQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796856079; x=1797460879;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BH8rcDgS760RGoXC8rOo+FHbzmaXlnmVzIhOQzB65ko=;
 b=nff1t+JPss7m5RSIw0cMNfcP/Xiqj/BXiL2V3d58SdPkcGAOPTPqA4p+n2N4CAGHrk
 n8RaTMrc72IX5WLA2OqlKDB/a8jjmz+mm0Zse/fgmzjMO2BqdJDlT+qwdz26Rpm7JtlM
 5PytTOFVVMZ8wpvT+xc2Q0Mdqb9n+wNGw6CMQwoe1KBlcqvALSu3tCOHt3uP1/axQo7F
 2EikU54u1Zd7BnjZl8Regvr/zbz4eHjj5a7xK1R/IhDfu9m1Lz+/i8ygHcRuF1dWJB1E
 ml8ry/2TA1Ptpy+hnrMCkg9xtAsx9WwOQg+QHQHWQWS4jmSRbjqt6OMOaJflbOjY3Qoz
 q/LA==
X-Forwarded-Encrypted: i=1;
 AL+hErGj58nLvYNxTHVZOhpADRvB6gv6CCNVRc8DnhSfOlTRUortVk9cbXYpXpFSHc/MxXU/tzim8YxN+MPv@nongnu.org
X-Gm-Message-State: AB4q+uFdjtn3XinCcZOq1fieM1/ZXNY7nwMr/K/Nw5+1F8OuYgF2Uvdd
 xtKYqJjmjGsPOd6h11ce5QTv1ib6EpAZQBU+s5IDhqfewjL3FtFaQjHVpgsmTWmPC/n/nrmL2v8
 BoiSY78SERw77Z9eJwTlVeoUp+kB0KPHDuA6w1a6+dgOLvyOoonkPCBEC7Q==
X-Gm-Gg: AZFdTZde56SqjrCHekOh/TwzaCOa5azuwirUiS+5PicuhHa9kZPyK2gUch7CiVuLlcs
 poL01n2XbIeo6iGvrdaWFVncpjc3DFfoD/y4m7pd/z3w6egzA34IR+7dGjIGwoRs5yVGzzYeL8i
 2GDqNLHRlHstI4ost6ypvxI9/hxSrV+KFtfjyTbwagtPi4XAvSehZcorXKh0OdOCV7+DaXaSb7y
 85HA0lps2YHJK9EaI7cljee8nnaCRnRYS+UAt136dUqXNjIYf+B8QODcGppSxuQwEcxgkXGFCKV
 Ppgkh1KuPwAlrrxgUeN5LWHQCQernIlk+fK1oz1EjXK1L1RN/U5F0Wu00kZhrjoetaYdMrYPezu
 YGSLRUEzSDfVta5/VtfgloNKHifRJ0faLzYDDVBtt9ZJEKeCOqkqxGHDC9VcSYq+d0Xx0YvIk3f
 qSYu4iaSSRfNIpAmTeLaospzMJjvbIrvj/Bd/K6n3XDA==
X-Received: by 2002:a05:693c:40c2:b0:387:43db:4d5 with SMTP id
 5a478bee46e88-389bc42d827mr4521797eec.2.1796856079276; 
 Wed, 09 Dec 2026 14:41:19 -0800 (PST)
X-Received: by 2002:a05:693c:40c2:b0:387:43db:4d5 with SMTP id
 5a478bee46e88-389bc42d827mr4521749eec.2.1796856078505; 
 Wed, 09 Dec 2026 14:41:18 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef97905sm11578638eec.16.2026.12.09.14.41.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 14:41:17 -0800 (PST)
Message-ID: <20d611f8-582c-4c97-9acd-8bd739dccba6@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:41:16 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 5/5] tests/functional: Add a test for the PCIe Endpoint
 devices
To: Manivannan Sadhasivam <mani@kernel.org>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
References: <20261204-pcie-ep-emulation-v2-0-ce3b3a393e7f@kernel.org>
 <20261204-pcie-ep-emulation-v2-5-ce3b3a393e7f@kernel.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261204-pcie-ep-emulation-v2-5-ce3b3a393e7f@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfX210M/1eF60Nb
 xZVsEZAhgCit813kULW2fzYvz/A5+l5sm6lwhD5bzlXeV7fDLrpNjvU77YKusH0XW53hk1BREvm
 3CW7axyieMbYSo1gRTb/eZwdVFNQfQs=
X-Proofpoint-ORIG-GUID: uRZgU0GcUbb2IygrZtalYjS5kVb0DPnk
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19d910 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=pzEuzWWT3O85Eq0F744A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: uRZgU0GcUbb2IygrZtalYjS5kVb0DPnk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NiBTYWx0ZWRfX/rk5TYFUmEYu
 UGNs7Uzk936+Pn2W2ZnAsTjX0KCuKhjZ3AMQKlbc9xttGUEOlkE0tAwnzd1G5FVq0vgq2BtpBJ6
 skHPH6roYFrhlqjnjVWKQZ72KI4pPVz77I0YT1WC35tIF/Fr6sa4CU2oghviuT10DLRWcoj4D+R
 7lzH1b3GVZRDu0qYX/EgTn6oV36KWHz2oe8H0DTwqoWNWWuV8RE1cBtSBsZUKQ+ilHIM6qkLz5X
 FeDrGO2Pqgpq7jiQckd6jxuQdkP5/od0sm2MXhXbcgoPH4AVdNZ2ad4IiicIoBEi84X5cUXJvQd
 1gIF4CKXLzMLJD1IpKDryUVZdl32u67m3OoKUMJi0kPZD0gLyHRcDMGxf9Vb0rkjxzi/mZGkLld
 lfEAAZLUeU0HYvZkYWkpPwqMQrDi/G6+ayakA50Ge2n+ihJuFX40t0Nns5Eld8SaWb3bwZV6S9l
 ZRxSVA1wCaCLEhh523Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090086
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/2026 5:02 AM, Manivannan Sadhasivam wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Boot a single aarch64 guest that drives both ends of an emulated PCIe
> link. The Endpoint Controller driver binds to pcie-ep-ctrl, a
> pci_epf_test Function is built through configfs, and starting the link
> makes the controller hotplug that Function onto a Root Port of the same
> machine. The same kernel then enumerates the Function as an ordinary PCI
> device, binds the pci_endpoint_test host driver to it, and the kernel
> selftest exercises the BARs and the memcpy data path across the link.
> 
> The guest kernel and root filesystem are a hosted artifact, because the
> Endpoint Controller driver that programs this device is not upstream
> yet. The script that builds both from pinned sources lives at
> https://github.com/Mani-Sadhasivam/qemu-ep-stack.
> 
> Subtests that cannot pass are excluded so that the run is deterministic,
> leaving the six BAR tests, the consecutive BAR test and the three memcpy
> transfers.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---
>  MAINTAINERS                              |   1 +
>  tests/functional/aarch64/meson.build     |   2 +
>  tests/functional/aarch64/test_pcie_ep.py | 114 +++++++++++++++++++++++++++++++
>  3 files changed, 117 insertions(+)
> 

Works as expected.

Tested-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Regards,
Pierrick

