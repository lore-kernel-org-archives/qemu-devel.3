Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE95606A32F
	for <qemu-devel@archiver.kernel.org>; Wed,  2 Dec 2026 21:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DlZXIO+h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X4LA97zB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYs8J-00037W-3C; Wed, 02 Dec 2026 16:44:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYs8E-00035u-Tz
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:44:55 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xYs8C-00078P-Qg
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 16:44:54 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B2LGpEE1316142
 for <qemu-devel@nongnu.org>; Wed, 2 Dec 2026 21:44:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 GM185LMdqXkbtmtaII6Fkp9u2gdGkVB9qyOkZGnVdEk=; b=DlZXIO+hWvRFHEPc
 oaRrLS5LJ/qxPyj79qXZst+Iw+fBLkxkbiEciHbt2QFaS3ie5IFijPctBpJd6NKw
 C+J2rmF0tk62SLEH682rbFe+N7zmI5x8Xj97op1UyYyPmkxkhXJUUcuEKuioAEHB
 3xUx65ybd6u4ZQB2MsJ6tCegu7tqX1t/HYFCq8uoMYra5IqvAIRCbqt8uOKG7apo
 92oBNsnM6Y2Jyp/ZyL/DI/6gQtbw9fgDg+QqBhdsCrY6TdnT57oRTeLZrSsVQ0Kv
 8DMgWC/AJdjO5F4Hyd1HXNZjpLb4AtVwO+C+LrmdKNUZUN5iNzd8IBz/hSvQATwc
 IVsOXg==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a2dfc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 21:44:50 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-16bc6f3fdb1so9944805c88.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 13:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796247890; x=1796852690; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GM185LMdqXkbtmtaII6Fkp9u2gdGkVB9qyOkZGnVdEk=;
 b=X4LA97zB8M8QwuGwMO4ham0fmsVzSsgrleLjaV1OHJHUbzDYvHa7kF2zH9ibj4vDBm
 YozPKVXGG0t5ZcCjCUhmP4E8PzpoPEVdWOI/Nx2hcvdc0j0ySgwztPKWt+1UFBJKEzIS
 qdoa/fqSoX5vh2u2YoWH6sY4EqTb/czI30Wtbm5jzepAcDt9cPMYJYEs+cA/0GONrLPT
 1MfZ/x1kl5sGzgce87Fb2/SZqAhGQ7qiUrkUlvXRzrYhEWVSSyImYCRA8/pbTruW0ZDG
 WWILCVGcfEa+K+J7GFDIj9G19vjTklZy0kCewaD17U0mKNIsbJAqnpPv9cTa4pepyd3Z
 zVHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796247890; x=1796852690;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GM185LMdqXkbtmtaII6Fkp9u2gdGkVB9qyOkZGnVdEk=;
 b=ZBNxjk4NRicPd2amoa2s2j/e7Dx/jW+Lc3+wxMH4C21DsjM5+PJod6R81CgI9d+hy2
 wCtJmmCpuHircpVjyCeBPw67f3DatpkwV0iUV+ByNoNw5CIkBamAMX9fqLqnJoB63J3s
 0Oi9j2stfTADDZzasGnQAbAGjVFmkovAtRbfj883dQ4Kpn6Ao+BbOYvdF9doPGMxoX2v
 mDtpVfw9UHV15o7Yf0jTGbVBoEw60eB9ma81P5kvWPE4nG7xl6vgFrdKRWsPOmhzYqsT
 U/0tnbDFyPfpZjUW66EFre+/rhMyhBLhBrPIB9W9Yh3KMUDj8GjXsinaIwwBnK88Pwmj
 tEPw==
X-Forwarded-Encrypted: i=1;
 AL+hErGvN35rf77ijC38sKfvKIFsXsxXyqsKYHT7CLeDZtlJ8LPegvB+cW6rAFQkpoV/D2MbsD4XuQMEteM+@nongnu.org
X-Gm-Message-State: APuU4Z/XoYI3qJ43zQ0IW7ugY9/DpZAVt8gUNC6yRhxZVHxdNmZxid6O
 XMSeacqe63n8G4VKtZutOQQHO162lfm+prTStjoZH/kWRlesML8FiX5rpJRsVdHzJ+yYsKHilkk
 BwxtzMMgmNFRboPJFV8PpChXXppjpE5Dux7GuBBhkWvM47GppcfgWfcb6FA==
X-Gm-Gg: AZFdTZd89+FMS3rb3A08Dmp8e3xt7XrjvzNacGmlQpgEdTlwZSH8TEJD1xtJX3y79Ck
 ErhfHuSix6TPtmzeGKLq+vrpBkiBlJOUN3iOqqLgmYWKULncYhOkyRGDzhq3YhacAjsUxs9Hc07
 M9l5IMpLbIGWSqUpDLdgFwzmhgyspRg+ZOkywlMDbPe+eIebAigpMpG9mjSE3W6ZU5Cl8WQz0FB
 BF1567ZyPCBMWE62ey9eZ8v+dvQ/Gyc293MeM+J2eTiuDLvFipUD7ao4uIN3SK3wUMXAM/qVO3m
 OEsbXl2t3FS8jke3I9Nu1L9n6G+hA6UzMOOTjKyizL2BrP5P1dvcsf197HsqvcFWU5HZM3su14q
 /59mQGxEp/99s3+ecDxANDPbRXmqKQNMZPq3NDzJFnLsUZZIoB6twfzBoaHRvLFMwVx5XK4Chm9
 czdx4R4QTnFRBfBbNWa2wEtp/uTggPTFbtTXdKsIOd9w==
X-Received: by 2002:a05:7022:1717:b0:1b5:b911:d048 with SMTP id
 a92af1059eb24-1b5b911d15fmr7241007c88.34.1796247889819; 
 Wed, 02 Dec 2026 13:44:49 -0800 (PST)
X-Received: by 2002:a05:7022:1717:b0:1b5:b911:d048 with SMTP id
 a92af1059eb24-1b5b911d15fmr7240985c88.34.1796247889178; 
 Wed, 02 Dec 2026 13:44:49 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55681301asm95852886c88.8.2026.12.02.13.44.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 13:44:48 -0800 (PST)
Message-ID: <9132ad6e-2dba-46fa-9e5e-6be4914f559b@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:44:47 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 1/1] tests/functional/hexagon: run the rest of
 the tests
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261201194839.2764301-1-brian.cain@oss.qualcomm.com>
 <20261201194839.2764301-2-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261201194839.2764301-2-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: pJRU1CzfbHMlH3mE2IkB2g5ScVDf331a
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b109152 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=qC_FGOx9AAAA:8 a=5vFef2XoAAAA:20 a=EUspDBNiAAAA:8 a=E6Yn5fdhaym4v39bOdgA:9
 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22 a=fsdK_YakeE02zTmptMdW:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NiBTYWx0ZWRfX9SVnWuA/JK3M
 nJQtEV80yePsGpso1bu0MdwBijKMojwrUGbyIShrRp9ulAll/pbDU0RwHKqTXbrptSVoF7M4kqh
 LHSeGR6uOfwMfT1r2kBJUPQKRdEX+qR5WNmxsjIBXWlTc2j7SUDPjeHoMf2ZWfH5S7RjyZ7pgKx
 ZryrKiaKx57KQS5PTnXVTND3nYvNRwJsegzPKYH/yy6IXXsf6fwMiP6EJjmj/qpv9XTPl+mmAbf
 vZKfHWnO6tfbUANHoltKvdB2Zp+EVLd7WbbaXu335D549BG+PctLytoI7XYYgwaMMcesq682w4n
 AhOBcIaXgAqmXDFkcgmzzLyPwRrDgxVu657FWsLimaapQiPClgP+JrG05yCOyY5hn+hAOdkJVx4
 L1XOhwebgApdZWUC3RBl4QkzRXmqtm3h/p0+lrcITKVuEliAwg5IOax9+XyuImLv6vXx0ox+Smj
 24uo5GARE8qDHaqojdg==
X-Proofpoint-GUID: pJRU1CzfbHMlH3mE2IkB2g5ScVDf331a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NiBTYWx0ZWRfX4ZqyetjRGwqU
 JZXTsGZpV6CzBxTG3LJyVY/UagKc4eqy5PSpm3H74LrAiFZp8kAFhJmRIN4+flgcEqKZr4xKFBe
 FJRtmhDnbJ6D+hDvCLyPgQYndJBy1YI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020086
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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

On 12/1/2026 11:48 AM, Brian Cain wrote:
> The arch and systest tarballs carry more binaries than were being run.
> Run the missing test cases, and add a Linux boot test for the QCS6490
> CDSP machine.
> 
> With this many tests in the one file, a busy host sometimes stalled the
> whole file until the test timeout.  The guest starts to print to the
> console as soon as it is launched, and does so with the BQL held.  If the
> test has not started to read the console by the time the socket is full,
> the guest blocks holding the BQL.  QMP is answered by the main loop, which
> needs the BQL, so the test cannot get a reply to a QMP command until it
> reads the console, and it cannot read the console while it waits for the
> reply.  Start the guest paused, and read the console while it is resumed.
> 
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  tests/functional/hexagon/meson.build        |   2 +
>  tests/functional/hexagon/test_arch_tests.py |  96 +++++++-
>  tests/functional/hexagon/test_linux.py      |  62 +++++
>  tests/functional/hexagon/test_systests.py   | 240 +++++++++++++++++++-
>  4 files changed, 394 insertions(+), 6 deletions(-)
>  create mode 100755 tests/functional/hexagon/test_linux.py
> 
> diff --git a/tests/functional/hexagon/meson.build b/tests/functional/hexagon/meson.build
> index 3dd40ed0463..565a056a951 100644
> --- a/tests/functional/hexagon/meson.build
> +++ b/tests/functional/hexagon/meson.build
> @@ -5,6 +5,7 @@ tests_hexagon_system_thorough = [
>    'qcom_dsp_firmware',
>    'systests',
>    'hlx',
> +  'linux',
>    'minivm',
>  ]
>  
> @@ -13,4 +14,5 @@ test_hexagon_timeouts = {
>    'qcom_dsp_firmware': 240,
>    'systests': 180,
>    'hlx': 180,
> +  'linux': 240,
>  }
> diff --git a/tests/functional/hexagon/test_arch_tests.py b/tests/functional/hexagon/test_arch_tests.py
> index a437e4d4aac..9f8835e0614 100755
> --- a/tests/functional/hexagon/test_arch_tests.py
> +++ b/tests/functional/hexagon/test_arch_tests.py
> @@ -4,6 +4,8 @@
>  #
>  # SPDX-License-Identifier: GPL-2.0-or-later
>  
> +import threading
> +
>  from qemu_test import QemuSystemTest, Asset
>  from qemu_test.cmd import wait_for_console_pattern
>  
> @@ -32,6 +34,23 @@ class ArchTestsUart(QemuSystemTest):
>          "64053b31e8e3acf7c97e7e82209b6bda",
>      )
>  
> +    def launch_and_wait_for_pass(self) -> None:
> +        """
> +        Run the guest until it prints PASS on the console.
> +
> +        Start the guest paused and read the console while resuming it, so
> +        that a guest blocked on a full console socket cannot deadlock QMP.
> +        """
> +        self.vm.add_args("-S")
> +        self.vm.launch()
> +        resume = threading.Thread(target=self.vm.cmd, args=("cont",),
> +                                  daemon=True)
> +        resume.start()

This looks like a genuine race condition in test framework, no?
I wonder if it should be the default for vm.launch().

> +        try:
> +            wait_for_console_pattern(self, "PASS")
> +        finally:
> +            resume.join(timeout=30)
> +

...

> diff --git a/tests/functional/hexagon/test_linux.py b/tests/functional/hexagon/test_linux.py
> new file mode 100755
> index 00000000000..68b08eeff71
> --- /dev/null
> +++ b/tests/functional/hexagon/test_linux.py
> @@ -0,0 +1,62 @@
> +#!/usr/bin/env python3
> +#
> +# Boot Linux on the QCS6490 CDSP machine, using H2 as the Hexagon VM host
> +#
> +# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> +#
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +from qemu_test import QemuSystemTest, Asset
> +from qemu_test import exec_command_and_wait_for_pattern
> +from qemu_test import wait_for_console_pattern
> +
> +
> +class HexagonLinuxQcs6490Cdsp(QemuSystemTest):
> +    """
> +    Boot a Hexagon Linux kernel with an initramfs.  The H2 "loadlinux"
> +    firmware runs the kernel as a guest of the Hexagon VM interface and
> +    hands it the device tree that QEMU generated.
> +    """
> +
> +    timeout = 240
> +
> +    ASSET_KERNEL = Asset(
> +        'https://artifacts.codelinaro.org/artifactory/'
> +        'codelinaro-toolchain-for-hexagon/23.1.2/qcs6490-cdsp/vmlinux',
> +        '1908e9c684df4eb44d700c4096e1b2f73af6652a874e377cd8c6af0f5760d66a')
> +    ASSET_INITRD = Asset(
> +        'https://artifacts.codelinaro.org/artifactory/'
> +        'codelinaro-toolchain-for-hexagon/23.1.2/qcs6490-cdsp/initrd',
> +        '2b958945b38db54145051f76b886f42dd5dee70db399f6222ccc54808d6bdd6b')
> +
> +    # The H2 hypervisor and its loadlinux, built for this machine's DDR
> +    # carve-out; it hands the device tree in r1:r0 on to the kernel.
> +    ASSET_H2 = Asset(
> +        'https://github.com/qualcomm/qemu-hexagon-testing/releases/'
> +        'download/v0.2.17b-h2/loadlinux_qcs6490-cdsp',
> +        'ad667005c7ae286de5a79f79613341f6e928da74cea31ced14772d5a94cb1716')
> +
> +    def test_linux_boot(self):
> +        self.set_machine('qcs6490-cdsp')
> +
> +        self.vm.set_console()
> +        self.vm.add_args(
> +            '-bios', self.ASSET_H2.fetch(),
> +            '-kernel', self.ASSET_KERNEL.fetch(),
> +            '-initrd', self.ASSET_INITRD.fetch(),
> +            '-append', 'console=ttyAMA0 mem=240M lpj=89124080 rdinit=/init',
> +        )
> +        self.vm.launch()
> +
> +        # The initramfs has no login: init prints this and starts a root shell
> +        wait_for_console_pattern(self, 'Please press Enter to activate this '
> +                                 'console.', failure_message='Kernel panic')
> +        exec_command_and_wait_for_pattern(self, '', '# ')
> +
> +        # All six hardware threads are Linux CPUs
> +        exec_command_and_wait_for_pattern(self, 'nproc', '6')
> +        exec_command_and_wait_for_pattern(self, 'uname -m', 'hexagon')
> +

yeah!

Regards,
Pierrick

