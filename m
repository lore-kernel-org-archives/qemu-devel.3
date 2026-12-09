Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D9F606A331
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iEYWR+yH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBJb+lu5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbQbN-0000lj-Hh; Wed, 09 Dec 2026 17:57:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbQbL-0000kp-Qc
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 17:57:31 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xbQbJ-0007Pt-IY
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 17:57:31 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9LLS2X2114847
 for <qemu-devel@nongnu.org>; Wed, 9 Dec 2026 22:57:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dKin7z7oc7k83WAsOs2PzA1IaARQ5QEhdtTsoui1jMA=; b=iEYWR+yHPWqij3FN
 i2DumaTTPzDgD/kCEMQ+v0jFiUk3wC/bgJ0geuzETlcr+pQ7sTmkBDeeDf87S0Cw
 nmvKJvpdE1g3dfxnnZguhg8mWImnEyX83ZolGX7dy/oyHrksEdqD22HouTeb9/l3
 H3Xbnh20hQGRluj2GonI9wE38sr+DDk4Ajef5Fz8tPXquJJqkpD9vm5mmvHKq1RD
 ZJV8vaSs6QXKqgF5ivdzslE1DRiSmgAMiPEBgDxS7swK8zzHGoHvqsqG3UghGdoO
 J9kjab4AR3ho7lmVYaD89BSnNfy7k9JNPDclASCc3rK8Tqx3NDYeWVPwlmM6w5Mn
 zFBpqg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8muj30x-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 22:57:27 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-386df943355so305132eec.1
 for <qemu-devel@nongnu.org>; Wed, 09 Dec 2026 14:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796857046; x=1797461846; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dKin7z7oc7k83WAsOs2PzA1IaARQ5QEhdtTsoui1jMA=;
 b=EBJb+lu5iP2YTxISBRY0UVms2uWiLckdsHV1N3ca5vcGmTmkXHEPY3YEGaYZeXKoeD
 3j1Ju56m4XOxGFu/sIc1sUvMzCuvdsTR1E3cM+jB38S+eyKwdc5C1OO9ZmEx1gnswJ7g
 QCKIWH9t3Ig0Qe7/619jagzK7vszIxJ/G1HnSxy+9Nq4po8tydR8V3uUwSznf7+IelYd
 1wH7d53d8MRseDA9+Tp9Y/cSVGLL2NZnjdjc+lr7LouJ/8hf5/1P6okhrDD+nu8YeOem
 5WOipWvOiOYY3+Hm0g7OojUzCgd/oJMpb5Zh0et2PAthliMi5iVSV1DjAeZxLy1hX3gz
 mLFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796857046; x=1797461846;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dKin7z7oc7k83WAsOs2PzA1IaARQ5QEhdtTsoui1jMA=;
 b=dmzxzOwZGMF0ZPhk8m/J1axqwm+DHBbl1I9QBamTqHyjhWKASPgAZYGcfQs5wDILB3
 N7c2LZOHlJQ5Vf9GnfmuyrThKuUtjVyfXVxlFVtdGW1MS8gUagauvr7AhYrRhP1M6WRM
 DzyloYEnatBJPgeIvKCN+I5oW/HSORorGrAYqh+8PfwAul1AZYX34lH98Omaunp5B2r6
 krr/aUCeyGDTUSRMNQ+dA8I48muGe66o1qqygQJalOgtvFNTZ6rMY9o81EDP/NAmrV0g
 WcdTETclp8wnsAbQzL5zn1R70+CwIaPK9NXofVqhSShqKnjwSIJN785wmcqDeUZeM7AQ
 0qlg==
X-Forwarded-Encrypted: i=1;
 AL+hErFCmnWrDpbhrMrOblcALtMxzIwEoWaBKzimOemN/fDjiBcVbLUipZVwU4y/Ys3Kf9ywZw4woutbJiAN@nongnu.org
X-Gm-Message-State: AB4q+uFS9Lk2KlVbsXv43quBP2MgLwk0MthSuvJr1PzekJnj/LmkpAVZ
 FwgRIe2J8ejZmPcOBpjcGPw5JscaLUGTuEPS8b0P4kz86JVYG/RSZP0Dtji7fBXNRuFJJ9jArD7
 X/0VEk7G29NNX3ijk/eKVP7FYp12MryRIUqLslD2OdPmk39Pp/EL9dq4tAQ==
X-Gm-Gg: AZFdTZf+P/KiaO7YBr3FqEz3hOzMRz8VrtfE3P2eDENoiDeeF1mfMYK9pr1+3Hjd56L
 aTocbdaEnDZNdRhq+vfw1fONnRejsQxaxWGgM8AMBfoMfrLGVVddr08SZLTeWRsfrDk4KPCBucF
 IuRatgFcJfV/TsAVjySfW3gerZIR1mEQxbh/B9ZksrD2S1nkIzB7wPrfaOFU2XmeRUeMpdFtvNj
 so5ALvCK9IDuDUXMEiPFvMG8hPZZrLmByYyZ8ZT1sQ6F91hvo0VpdRhvNh1mFCjSSH7oQVZ6LSE
 lgGSbrmdGF+eg+cwzmIwWUWiLlYMm0JRNDaGpip3UybcRFjcH8AWabHBWrPQxo9Al4kF0XqJNNV
 /Nqz1tVDn16Zg9lyA54uoRD/fmJ2K4UMy+xLU1J1hpnF6G5ScwGINbmFO217iwvh73apjmGcDUi
 bom9lNAjoH3O7v3mAw1LYi8/x2aaNWo21vS73sigWU0w==
X-Received: by 2002:a05:693c:4154:10b0:36a:2f6c:490e with SMTP id
 5a478bee46e88-389ccb89f9emr949435eec.6.1796857045800; 
 Wed, 09 Dec 2026 14:57:25 -0800 (PST)
X-Received: by 2002:a05:693c:4154:10b0:36a:2f6c:490e with SMTP id
 5a478bee46e88-389ccb89f9emr949418eec.6.1796857045221; 
 Wed, 09 Dec 2026 14:57:25 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef6b06bsm12852832eec.12.2026.12.09.14.57.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 14:57:24 -0800 (PST)
Message-ID: <7e51a5ea-c18c-49d1-98a9-d2fe6fe891eb@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 14:57:23 -0800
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
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b19dcd7 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8 a=CJuQ7n-ghv9drN_okgEA:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: 11dkmdKVeUWA7ZEgXlg-qn-PciQaoolp
X-Proofpoint-ORIG-GUID: 11dkmdKVeUWA7ZEgXlg-qn-PciQaoolp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA4NyBTYWx0ZWRfX1+iFWnp9zge8
 irSr4TZnGHEVuXy1JOLVGMIJKyZa8VsJhROnr1fL0VJgc39BEJL6siKKMmL2Pnp7assd9+MKAiw
 6L+E4mwJOJYtDg4v4J9zgxgRLKOeTr4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA4NyBTYWx0ZWRfX22xMomHIWEFe
 fRt+shVi5Hl14f+iBjjE75CV4Y+NkZOwjlG1LrnVipOd0Mj9KDHmPTWP5fjnqRisl6TXov852xF
 6y3vGIeIELxLt5ZK1iRmts7Ji0K2P7YELbLFmix1APzhejvWFhvnTWvu7s1DnE6hYtrOlyZV6WI
 XJ7Nik816i8hw9UDsOSWI8aqD6aoNGWFJZsMnh7g1KxGPyrI/5PVacIIrRfbhWmVPPtNVzU7KCk
 gBEcMGHgLnbwwgxqJQ2W43VyCmaNPCeOa3p7YiBQpcLzZbNe9v+W53EKwZDuwVdPa3sIVL3KhR6
 ePNAgTS2qaI96F1AgvBYT9qbvz/wCESh0FuNbMZmkMv7ciTz1z5hN+sZmgN0lZKZk0/6dWMRHqs
 8gHfdgPhmm2183ut6wGRJeTHWH2gStfDwIk1ve6Kb5JP7fb8qEMHIg0UiZnrW4X9ePsHbR4einM
 URz5ti556O0tIxVSecw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090087
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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

Should be qemu-ep-artifacts repo.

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
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 55a7e11e7e..adf9733e29 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -2323,6 +2323,7 @@ F: hw/pci/pcie-ep-generic.c
>  F: include/hw/pci/pcie-ep-generic.h
>  F: hw/misc/pcie-ep-ctrl.c
>  F: include/hw/misc/pcie-ep-ctrl.h
> +F: tests/functional/aarch64/test_pcie_ep.py
>  
>  ARM PCI Hotplug
>  M: Gustavo Romero <gromero@redhat.com>
> diff --git a/tests/functional/aarch64/meson.build b/tests/functional/aarch64/meson.build
> index f0881bed16..3b622b6d5a 100644
> --- a/tests/functional/aarch64/meson.build
> +++ b/tests/functional/aarch64/meson.build
> @@ -7,6 +7,7 @@ test_aarch64_timeouts = {
>    'device_passthrough' : 720,
>    'imx8mm_evk' : 240,
>    'imx8mp_evk' : 240,
> +  'pcie_ep' : 720,
>    'raspi4' : 480,
>    'reverse_debug' : 180,
>    'rme_virt' : 1200,
> @@ -39,6 +40,7 @@ tests_aarch64_system_thorough = [
>    'imx8mp_evk',
>    'kvm',
>    'multiprocess',
> +  'pcie_ep',
>    'raspi3',
>    'raspi4',
>    'replay',
> diff --git a/tests/functional/aarch64/test_pcie_ep.py b/tests/functional/aarch64/test_pcie_ep.py
> new file mode 100755
> index 0000000000..f52aad4f25
> --- /dev/null
> +++ b/tests/functional/aarch64/test_pcie_ep.py
> @@ -0,0 +1,114 @@
> +#!/usr/bin/env python3
> +#
> +# Functional test for the emulated PCIe Endpoint Controller and Function
> +# based on tests/functional/aarch64/test_device_passthrough.py
> +#
> +# Copyright (c) 2026 Qualcomm Innovation Center, Inc. All rights reserved.
> +#
> +# Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> +#
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +from os.path import join
> +
> +from qemu_test import LinuxKernelTest, Asset
> +from qemu_test import exec_command_and_wait_for_pattern
> +
> +
> +class Aarch64PcieEndpoint(LinuxKernelTest):
> +
> +    # The Endpoint Controller driver this device is programmed by is not
> +    # upstream yet, so the guest kernel is a custom build. Both the kernel and
> +    # the root filesystem are produced by:
> +    #
> +    #   https://github.com/Mani-Sadhasivam/qemu-ep-artifacts
> +    #   $ ./build.sh
> +    ASSET_PCIE_EP_STACK = Asset(
> +        ('https://github.com/Mani-Sadhasivam/qemu-ep-artifacts/'
> +         'releases/download/build/pcie-ep-stack.tar.xz'),
> +        'f0848c460538116dfe6058854be801077c6940ccaf849629c7d4b9f5d9e70598')
> +
> +    # Subtests that cannot pass in this environment are excluded so that the
> +    # run is deterministic:
> +    #
> +    #   BAR_SUBRANGE_TEST  needs BAR write sizes the test function does not
> +    #                      accept for every BAR
> +    #   LEGACY_IRQ_TEST    INTx is not routed on the virt machine
> +    #   MSIX_TEST          the controller does not implement MSI-X
> +    #   DOORBELL_TEST      the controller does not implement a doorbell
> +    #   DMA variant        DMA engine is not emulated
> +    #
> +    # MSI_TEST is left in and reports as skipped, because only one MSI
> +    # interrupt is configured below.
> +    SELFTEST_FILTER = ('-T BAR_SUBRANGE_TEST -T LEGACY_IRQ_TEST'
> +                       ' -T MSIX_TEST -T DOORBELL_TEST -V dma')
> +
> +    # Six BAR tests, the consecutive BAR test and the three memcpy transfers
> +    # pass. MSI_TEST is skipped because it wants a second MSI vector.
> +    SELFTEST_RESULT = 'Totals: pass:10 fail:0 xfail:0 xpass:0 skip:1 error:0'
> +
> +    def test_pcie_ep(self):
> +        self.set_machine('virt')
> +        self.require_accelerator('tcg')
> +        self.require_device('pcie-ep-ctrl')
> +
> +        self.archive_extract(self.ASSET_PCIE_EP_STACK, format='tar')
> +        stack = self.scratch_file('pcie-ep-stack')
> +
> +        self.vm.add_args('-cpu', 'cortex-a57')
> +        self.vm.add_args('-m', '1G')
> +        self.vm.add_args('-no-reboot')
> +        # The Root Port the controller hotplugs the Function onto.
> +        self.vm.add_args('-device', 'pcie-root-port,id=rp0,bus=pcie.0,'
> +                                    'chassis=1,slot=1,hotplug=on')
> +        self.vm.add_args('-device', 'pcie-ep-ctrl,target-bus=rp0')
> +        self.vm.add_args('-append', 'console=ttyAMA0')
> +
> +        self.launch_kernel(join(stack, 'Image'),
> +                           initrd=join(stack, 'rootfs.cpio.gz'),
> +                           wait_for='EP_GUEST_READY')
> +
> +        prompt = 'ep-sh# '
> +
> +        # The controller is registered with the Endpoint framework, which
> +        # names it after its device tree node.
> +        exec_command_and_wait_for_pattern(
> +            self, 'ls /sys/kernel/config/pci_ep/controllers', 'pcie-ep')
> +
> +        # Build a test Function and bind it to the controller.
> +        for cmd in ('cd /sys/kernel/config/pci_ep',
> +                    'CTRL=$(ls controllers/ | head -n 1)',
> +                    'mkdir functions/pci_epf_test/ep0',
> +                    'echo 0x104c > functions/pci_epf_test/ep0/vendorid',
> +                    'echo 0xb00d > functions/pci_epf_test/ep0/deviceid',
> +                    'echo 1 > functions/pci_epf_test/ep0/msi_interrupts',
> +                    'ln -s functions/pci_epf_test/ep0 controllers/$CTRL/'):
> +            exec_command_and_wait_for_pattern(self, cmd, prompt)
> +
> +        # Starting the link hotplugs the Function onto the Root Port.
> +        exec_command_and_wait_for_pattern(
> +            self, 'echo 1 > controllers/$CTRL/start', prompt)
> +
> +        # Wait for the host side of the same kernel to bind its driver.
> +        exec_command_and_wait_for_pattern(
> +            self,
> +            'for i in $(seq 30); do [ -e /dev/pci-endpoint-test.0 ]'
> +            ' && break; sleep 1; done',
> +            prompt)
> +
> +        # Report whether the device node turned up. printf assembles the token
> +        # so that the shell echoing this command back cannot match it, and a
> +        # link that never came up fails here instead of timing out the test.
> +        exec_command_and_wait_for_pattern(
> +            self,
> +            "printf 'EP_DEV_%s\\n' $([ -e /dev/pci-endpoint-test.0 ]"
> +            " && echo READY || echo MISSING)",
> +            'EP_DEV_READY', 'EP_DEV_MISSING')
> +
> +        exec_command_and_wait_for_pattern(
> +            self, 'pci_endpoint_test ' + self.SELFTEST_FILTER,
> +            self.SELFTEST_RESULT)
> +
> +
> +if __name__ == '__main__':
> +    LinuxKernelTest.main()
> 


