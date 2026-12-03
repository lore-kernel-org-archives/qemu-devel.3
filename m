Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BF0606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 01:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TxAdPrAF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lz6z37ZA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYveJ-0007TA-K2; Wed, 02 Dec 2026 20:30:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYveH-0007QE-3X
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:30:13 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYveE-0007ZR-Ah
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 20:30:12 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B306A1s2220880
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 01:30:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4GLiATLu090AjdGx2WRoqLNrgFXLucEqdF5sEXOMOdU=; b=TxAdPrAFEutAnYIP
 Z+jISyP6UJNM+YiK4XIbVPOaMDlVpYIq1/LXfOCELeh05kWFPvZvv6XCcY/b2xbr
 GAKqdZudEp/ebN1Bf/AjJRg6zfs8i8IuxImHnqEl6x8Mw825szuSXrz+CCUlCMhe
 IqI3sJhyb2pUOUgXJR0LF0oIrBOHFjwWqrko7yd1aPc/OeY0IZx7kZ9pTIChMepu
 JAoTc+Sj0eQa1g0KcrqXgcY4oPC46q2JnZ8uBGPYISd+FQtIQqQYSDaQSvtzynlz
 PLKwFSfhaYs4BZL4sopfohRtd4ShF3B1D4Oz1bpivlRzf4v40iP9b8uJZ1uSYrGP
 VoYj9w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwju833-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 01:30:07 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-382af5cfc58so8463683eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 17:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796261407; x=1796866207; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4GLiATLu090AjdGx2WRoqLNrgFXLucEqdF5sEXOMOdU=;
 b=Lz6z37ZAIawPfe+XUf9mNJd/5Bj4tVhd/QFo1bxOtszuH5HbZbYlpD5nmY4dlQR6Q2
 DzLapA3qhEsVOxXiWguSjIzjmASx7tUp6Ojg4cASqkF5Y4Jn/kkZzUAKB/MFVJVncFsX
 9d5ixLPMeF8GS9KgUZ+gntlokrOGRm5ZlJN4LDyNZTI97Tog2ITfvNscXsbXNAsls+O+
 OM5bVKiP2QgIG6c8zoUnuGx+1Ybn0jOfvvmG/TyJGaVN7Lldu2rAgI9d/cIlhIog37Ez
 n58VqLarm4D8sWsjyjGWzSrhaE7IrtukbouFjo90SH7aB3qlbDBSV5wX1+wCeUqN6oaq
 JUcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796261407; x=1796866207;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4GLiATLu090AjdGx2WRoqLNrgFXLucEqdF5sEXOMOdU=;
 b=IVVH8CStsNdaQ9Qyi0wWwuqNijEtMnmvE9c+Q1hExIDQ3S3qJtIW9LP0CDnyLJ3TIq
 Sgz6a4bkGyo4wYXP0SnJhEuZFMT/NA4cImFcQZ7SOhBRf0L8NL3srltcsWksBgSaC0FN
 fcr/x3XJMGHrEFlHWMHpb9paQMKm8rffxwtuaW0pfkHFyiC4JC6bcFE+VF52ocCoJSOw
 NOmEBqCNKJxMcdSBQmqUnLoZJQ0/pFEBs5bX0ri1POmJosJ4eKypC95J0IQQBkic8eZp
 WgMeLFueBv2M6zdyzv7k3JUSznlLwaafjwtt9qck8AnxqX0AhyuCpTzBqiIo4eqKlKR6
 wPpg==
X-Forwarded-Encrypted: i=1;
 AL+hErH1l2Gimt81ZgmikNPBKC9kOW8OAIsU3ex7RxOqVdApliFpdd94bGUpLKkkIoQyVK59rgaEWLDVu2mQ@nongnu.org
X-Gm-Message-State: APuU4Z8dEFTetqvxmlUA0QK5822ue+TTcY9DFG6d9pYrsJPGjKS4KYTw
 PTxHoy8kxjLEvJfejTw+d3+d1vpmwyE22pJiCZYQhthfInEB5ZFtX2+vs3OD/3Oxblr0xU4Hapk
 u1b5yc9DRx4qu7MaESjp7yTr5314W+HCWfJD+U6/fPRsS26RkF5DyC+cL4g==
X-Gm-Gg: AZFdTZd2dPD97UBeLX6OSKC90p9XuYB5FZXauglPXNClYFRTVd8Aac9wHUZ5oKwtJc7
 /2iWB0JNpKcJrO0eMBnWblnkbRWe/tlF04C3n8hOXf7sssTyh4rrxXty2KtMyzRfqOKC06PrnVK
 ODoPdynGRE6Mkbmp2XlUe/P/8YPFxkJokCJEs8Z291SPYm/8/LsNYr/ESmq4G/X2AFzICiUtOLx
 3NcLqeGD8tbeJA8ClysFa4AXGGomcLgSokksUGoIGUojNAGm5u3fdvigIt6Oq7PNk7NWIXlQzCZ
 cFE3eHjTVTgBFUcFT4qvKLcmtnmSkkqTB79gkDXV57klHldnwr+fALX67PHYoMl4vlI55PS3WGT
 Una9QTCH21LAfHVlTVIYA9lD4cXKN/K8rcES+xvbkKCvV9glJ80trRVVrmhl3ovjXor/te37UQR
 Olk4CDJXtE2QtsjjCZNsOXFImp4wfCf3+5LoTkOVoLh4z53iIqZdY=
X-Received: by 2002:a05:7301:4718:b0:369:fbc1:89c2 with SMTP id
 5a478bee46e88-3856e63afdbmr44119830eec.8.1796261406953; 
 Wed, 02 Dec 2026 17:30:06 -0800 (PST)
X-Received: by 2002:a05:7301:4718:b0:369:fbc1:89c2 with SMTP id
 5a478bee46e88-3856e63afdbmr44119799eec.8.1796261406366; 
 Wed, 02 Dec 2026 17:30:06 -0800 (PST)
Received: from [192.168.1.199] (104-54-226-75.lightspeed.austtx.sbcglobal.net.
 [104.54.226.75]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38567ea2cc5sm109787892eec.29.2026.12.02.17.30.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 17:30:05 -0800 (PST)
Message-ID: <20ce2c6f-630b-411c-8f22-f9ff367390f0@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 19:30:04 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-12.0 1/1] tests/functional/hexagon: run the rest of
 the tests
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
References: <20261201194839.2764301-1-brian.cain@oss.qualcomm.com>
 <20261201194839.2764301-2-brian.cain@oss.qualcomm.com>
 <9132ad6e-2dba-46fa-9e5e-6be4914f559b@oss.qualcomm.com>
Content-Language: en-US
From: Brian Cain <brian.cain@oss.qualcomm.com>
In-Reply-To: <9132ad6e-2dba-46fa-9e5e-6be4914f559b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: sxZ5gw_b1AxbcUn9pxu-CRECOgQkbvx5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwNSBTYWx0ZWRfX04lF5LddEgWT
 cg0W6uQcpzRgctUGwj/Cv1RTXOoQBdAntlOG9jhboxR44rfxYdgWYTU/orBql+0Bv1fctIdP2IF
 NmVVLffY3Wzx3NBpaZNXEF3BpgOqtyU=
X-Proofpoint-GUID: sxZ5gw_b1AxbcUn9pxu-CRECOgQkbvx5
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b10c61f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=x6rl1zRT+JsLSO7OGbGBKQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=qC_FGOx9AAAA:8 a=5vFef2XoAAAA:20 a=EUspDBNiAAAA:8 a=1gftEECePt1ptlOQhDkA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
 a=fsdK_YakeE02zTmptMdW:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwNSBTYWx0ZWRfX0ja+rWj/AQyv
 lipEQRVzinRIDx8nEZrfPEie2UaxHF+lqDe+FtEGw8XJmBu12eE8sY793bIag7N4Xg9D6T2qnW3
 ZnTU0ELYUWL7XDmT8T9IsLiHgs6iy6pzB5QLwgjD2cZjGtfm4af5QQiHcNuyCvjhruyr08pZIjo
 0myI/AgBO8egcJc/uttbszJUtXTmM5DG28FDhGMsjZIHcLTwdDbS1c0C0aqqyaLjMqX1za9IKlA
 qkjkxGBS6y+1KmOXfkmtMzEeZau/zLxEBYO8zh0jgqh6rVTc1cUvrDdVK9HeTAxFnnYwxAIlVTM
 OSt6izQAQ4BYJF1C06Gbqsu4JlS8IEXFRI9VFFqs9T6TzYImZ8nJx1APMh1dqQpW6H0I30gtcv8
 0Zj0UYEKDqH4zh/s22ZG1VA8w8fdV2bUn+8MsQdGjZMrCAKLdehftn3cb5V0GscdX4EeCVL3qji
 jSSl9uTve3+4H4gLzqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030005
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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


On 12/2/2026 3:44 PM, Pierrick Bouvier wrote:
> On 12/1/2026 11:48 AM, Brian Cain wrote:
>> The arch and systest tarballs carry more binaries than were being run.
>> Run the missing test cases, and add a Linux boot test for the QCS6490
>> CDSP machine.
>>
>> With this many tests in the one file, a busy host sometimes stalled the
>> whole file until the test timeout.  The guest starts to print to the
>> console as soon as it is launched, and does so with the BQL held.  If the
>> test has not started to read the console by the time the socket is full,
>> the guest blocks holding the BQL.  QMP is answered by the main loop, which
>> needs the BQL, so the test cannot get a reply to a QMP command until it
>> reads the console, and it cannot read the console while it waits for the
>> reply.  Start the guest paused, and read the console while it is resumed.
>>
>> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
>> ---
>>   tests/functional/hexagon/meson.build        |   2 +
>>   tests/functional/hexagon/test_arch_tests.py |  96 +++++++-
>>   tests/functional/hexagon/test_linux.py      |  62 +++++
>>   tests/functional/hexagon/test_systests.py   | 240 +++++++++++++++++++-
>>   4 files changed, 394 insertions(+), 6 deletions(-)
>>   create mode 100755 tests/functional/hexagon/test_linux.py
>>
>> diff --git a/tests/functional/hexagon/meson.build b/tests/functional/hexagon/meson.build
>> index 3dd40ed0463..565a056a951 100644
>> --- a/tests/functional/hexagon/meson.build
>> +++ b/tests/functional/hexagon/meson.build
>> @@ -5,6 +5,7 @@ tests_hexagon_system_thorough = [
>>     'qcom_dsp_firmware',
>>     'systests',
>>     'hlx',
>> +  'linux',
>>     'minivm',
>>   ]
>>   
>> @@ -13,4 +14,5 @@ test_hexagon_timeouts = {
>>     'qcom_dsp_firmware': 240,
>>     'systests': 180,
>>     'hlx': 180,
>> +  'linux': 240,
>>   }
>> diff --git a/tests/functional/hexagon/test_arch_tests.py b/tests/functional/hexagon/test_arch_tests.py
>> index a437e4d4aac..9f8835e0614 100755
>> --- a/tests/functional/hexagon/test_arch_tests.py
>> +++ b/tests/functional/hexagon/test_arch_tests.py
>> @@ -4,6 +4,8 @@
>>   #
>>   # SPDX-License-Identifier: GPL-2.0-or-later
>>   
>> +import threading
>> +
>>   from qemu_test import QemuSystemTest, Asset
>>   from qemu_test.cmd import wait_for_console_pattern
>>   
>> @@ -32,6 +34,23 @@ class ArchTestsUart(QemuSystemTest):
>>           "64053b31e8e3acf7c97e7e82209b6bda",
>>       )
>>   
>> +    def launch_and_wait_for_pass(self) -> None:
>> +        """
>> +        Run the guest until it prints PASS on the console.
>> +
>> +        Start the guest paused and read the console while resuming it, so
>> +        that a guest blocked on a full console socket cannot deadlock QMP.
>> +        """
>> +        self.vm.add_args("-S")
>> +        self.vm.launch()
>> +        resume = threading.Thread(target=self.vm.cmd, args=("cont",),
>> +                                  daemon=True)
>> +        resume.start()
> This looks like a genuine race condition in test framework, no?
> I wonder if it should be the default for vm.launch().

I felt like that would change the general testing too much to make it 
the default to start halted.

IIUC Hexagon is the first/only architecture using semihosting for many 
functional tests and that could be a factor in why we're uniquely 
encountering this.  Then again, it might be plausible that a fast enough 
guest could cause a similar issue with a UART.

>> +        try:
>> +            wait_for_console_pattern(self, "PASS")
>> +        finally:
>> +            resume.join(timeout=30)
>> +
> ...
>
>> diff --git a/tests/functional/hexagon/test_linux.py b/tests/functional/hexagon/test_linux.py
>> new file mode 100755
>> index 00000000000..68b08eeff71
>> --- /dev/null
>> +++ b/tests/functional/hexagon/test_linux.py
>> @@ -0,0 +1,62 @@
>> +#!/usr/bin/env python3
>> +#
>> +# Boot Linux on the QCS6490 CDSP machine, using H2 as the Hexagon VM host
>> +#
>> +# Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>> +#
>> +# SPDX-License-Identifier: GPL-2.0-or-later
>> +
>> +from qemu_test import QemuSystemTest, Asset
>> +from qemu_test import exec_command_and_wait_for_pattern
>> +from qemu_test import wait_for_console_pattern
>> +
>> +
>> +class HexagonLinuxQcs6490Cdsp(QemuSystemTest):
>> +    """
>> +    Boot a Hexagon Linux kernel with an initramfs.  The H2 "loadlinux"
>> +    firmware runs the kernel as a guest of the Hexagon VM interface and
>> +    hands it the device tree that QEMU generated.
>> +    """
>> +
>> +    timeout = 240
>> +
>> +    ASSET_KERNEL = Asset(
>> +        'https://artifacts.codelinaro.org/artifactory/'
>> +        'codelinaro-toolchain-for-hexagon/23.1.2/qcs6490-cdsp/vmlinux',
>> +        '1908e9c684df4eb44d700c4096e1b2f73af6652a874e377cd8c6af0f5760d66a')
>> +    ASSET_INITRD = Asset(
>> +        'https://artifacts.codelinaro.org/artifactory/'
>> +        'codelinaro-toolchain-for-hexagon/23.1.2/qcs6490-cdsp/initrd',
>> +        '2b958945b38db54145051f76b886f42dd5dee70db399f6222ccc54808d6bdd6b')
>> +
>> +    # The H2 hypervisor and its loadlinux, built for this machine's DDR
>> +    # carve-out; it hands the device tree in r1:r0 on to the kernel.
>> +    ASSET_H2 = Asset(
>> +        'https://github.com/qualcomm/qemu-hexagon-testing/releases/'
>> +        'download/v0.2.17b-h2/loadlinux_qcs6490-cdsp',
>> +        'ad667005c7ae286de5a79f79613341f6e928da74cea31ced14772d5a94cb1716')
>> +
>> +    def test_linux_boot(self):
>> +        self.set_machine('qcs6490-cdsp')
>> +
>> +        self.vm.set_console()
>> +        self.vm.add_args(
>> +            '-bios', self.ASSET_H2.fetch(),
>> +            '-kernel', self.ASSET_KERNEL.fetch(),
>> +            '-initrd', self.ASSET_INITRD.fetch(),
>> +            '-append', 'console=ttyAMA0 mem=240M lpj=89124080 rdinit=/init',
>> +        )
>> +        self.vm.launch()
>> +
>> +        # The initramfs has no login: init prints this and starts a root shell
>> +        wait_for_console_pattern(self, 'Please press Enter to activate this '
>> +                                 'console.', failure_message='Kernel panic')
>> +        exec_command_and_wait_for_pattern(self, '', '# ')
>> +
>> +        # All six hardware threads are Linux CPUs
>> +        exec_command_and_wait_for_pattern(self, 'nproc', '6')
>> +        exec_command_and_wait_for_pattern(self, 'uname -m', 'hexagon')
>> +
> yeah!
>
> Regards,
> Pierrick

