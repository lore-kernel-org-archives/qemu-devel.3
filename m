Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA38606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZYLqgHe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VWbYBrcW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc2K9-0008Pu-CN; Fri, 11 Dec 2026 10:14:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc2K7-0008PX-Jz
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:14:15 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xc2K1-0006Md-9U
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 10:14:14 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBEvXpJ140936
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:13:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rr/euNv4Y5mrQ2C9UjHNaRNJjN6lCV4985d7WLHhqzw=; b=LZYLqgHeXJCwSnwM
 IjE5NFPnZJBU+suZydTIOKJovQMuOfb63FsPuFfna+gQ24Ey66gm+7L0fUGZajzg
 qQ0OXE3jBKthhalW660jIb3S+zD8z2MxmJ0UMDguvUKr6J0xQ7y5X1g+zcOuA9JD
 cHq9+7Zb9x3QuAE4nlT70scIGPleNFzYVwDpQMVMtNwHaAjVpdTznEH9QBjMBSoc
 936bcFxDr1acOaJCNQCw2iSQZ/LMTU7png/x1XkUG/R04kIZLvTuMNxK4vsV0TFr
 HkRlRjUkSj1zGVhTAccOWa7WWn3OSy3pSqoKycE3gTag+SWTGExZ/Ob+Qu9kblFF
 TokGHw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbt3t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 15:13:55 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7b206156cc6so871164137.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 07:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797002034; x=1797606834; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=rr/euNv4Y5mrQ2C9UjHNaRNJjN6lCV4985d7WLHhqzw=;
 b=VWbYBrcWuKnCNgTCoHS3n6KRc0D3PrRe/Zie6IkrsJRjjJ1B4XTPuea556QjACMlkQ
 n8uRJQAg6U1DJ0sMSGwNkDb3+eoo1GgVoFJpnn+pNPUJMHGYJirYzUGcBYkSC4BRhtqW
 hh3UyiskcDZjqo0NuI6E84G8lRx7OiElgs/T3Jp95LAoJKCVwZqKyHTQRnn8yKnQ1+bc
 4x/JjhDmKxXv4y2yXMOaniwTbfD5G38Q/KNWmNSa9YVz04j8Uj6IrVuUKfDxeWPfSlUp
 RT0w4CCvE8tmkHP4GskLFRVJpDF4zrMnyvrK02g3KclTr8RMNePccvp/vTRdWBcvQ/du
 Mafw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797002034; x=1797606834;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=rr/euNv4Y5mrQ2C9UjHNaRNJjN6lCV4985d7WLHhqzw=;
 b=s5UbhM/uzI/oUjs75HOHcZxPsjRl1v0plpbOxOex/MM2+wKv4eKSU9TCJth4ImLnsz
 ZyUsLZFpxU0UC9LX1fgfUyt2Y848gcJIpYiPWHOftgZQCvwcEgVo4M7QAQbDNE1muud1
 8ey/2/+jn3yUNfvD+pB7ITUD/pET0IMS+2et/ZGvtOzXmgrXxDUyCffSMvsJ2jR7uSo3
 TLaH4tRMqgAsBsYWeyklwUFeqoFfd4Q2LRu1whFOUn7oOvkG+dez48JijKfHNcUhmywz
 tWRDRnIhWHmOQ+zqMR+5ZN3gNGLhG7E5VGPfO9oa1JS6iVl2RnP7eFO1bHZQz1cJag9E
 5zsg==
X-Forwarded-Encrypted: i=1;
 AL+hErFz0K46ErBvDagkGDdhpWXCW7WuiiWxVTSAEhzQzs7jIPrqE0wxhSp99bNwTsRSODu2XzxArrjkItVh@nongnu.org
X-Gm-Message-State: AB4q+uGavrQx2o1O0cln2nqAgYyeSL8y3Q2qPFhSX37JVhI+YXJj9i6p
 E68VWhtviHvPm8EG6gO1ITJ7Ec38AG7yf5fymGOZKlgzyfKsd+8AKlyzyL4rLhywKWcF08viHJm
 QkdmsKpG7IvjrBP2cDbrKotcwl8rjH/qR+ncTS7xD2BZIjp+Kv2/aL0hNnw==
X-Gm-Gg: AZFdTZccoIycI64AEfG1neIGDz/8oMeU/gCGGB3AEmMdm1Qx/4o8ZUN3cDmClRU+nqa
 2Rutp3gVCU0OM2DBXblO4GTZOXGcFaWeXJBV2ztd9bKxDI+IkBsNuMIJWo/ytH1E20+SqPIaLWC
 RJWJcxKG6fvdJ+yXkFuaV3X1Y4q0+Ew2PoT5dO6zuf6iHVt9oFh57lO4qBY6/c52oKKkEXwtTfG
 1GAscdtyzEUQ+E7SZbt1BraIWkkPBF9E6rkoc3LKAqAdCvEtvcx53I5C/JYaDzJj8gf0TO3MrrR
 65m5lFSIJfzx5opoQzj5fthwTQWeJwaJI2HEZwzSiy2RmHf6cIsHVhGyx66zlOWou8C+NZQFeZ6
 J1LUAlHI7iQ+K30+rD5/bOKGJAcu6TFTdkMYGWv4Py02RCU4wDZzqWc541P4gnO71DsAosVe8XM
 wcy674ncyNcvZhwgNVQQ==
X-Received: by 2002:a05:6102:3ec3:b0:7db:320c:8f2e with SMTP id
 ada2fe7eead31-7db7328b1f1mr2466752137.23.1797002034083; 
 Fri, 11 Dec 2026 07:13:54 -0800 (PST)
X-Received: by 2002:a05:6102:3ec3:b0:7db:320c:8f2e with SMTP id
 ada2fe7eead31-7db7328b1f1mr2466724137.23.1797002033608; 
 Fri, 11 Dec 2026 07:13:53 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a496beesm62493095e9.9.2026.12.11.07.13.52
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 07:13:52 -0800 (PST)
Message-ID: <26851a97-afd5-49d3-907f-2a052b0343f4@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:13:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/6] tests/functional/i386: Test QBasic BLOAD into VGA
 memory
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Bernhard Beschow <shentey@gmail.com>, Sven Schnelle <svens@stackframe.org>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Thomas Huth <th.huth+qemu@posteo.eu>, Zhao Liu <zhao1.liu@intel.com>,
 John Snow <jsnow@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>
References: <20261211000829.3396-1-philmd@oss.qualcomm.com>
 <axvIxrgO9QqMQtz9@redhat.com> <axwHhOPXZ37mJ5FT@redhat.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <axwHhOPXZ37mJ5FT@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: K6sTvKg-z-k_-aDIIKiqB3au-2z1U5y1
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c1333 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=UdoOVTzMAAAA:8
 a=EUspDBNiAAAA:8 a=bB6lrgUF3Mp-tA6FcrUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=vjU2_NAFTuDQlPl8oFLe:22
X-Proofpoint-ORIG-GUID: K6sTvKg-z-k_-aDIIKiqB3au-2z1U5y1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX++GWwgw+08SK
 RDCV1SKGnN5Dkqpvyzcqkw+HI+WFv75shHkXKyKhPFJKhmjMl69FCUQ1VWKNBNdRKwIV8tuVH/n
 SH+UQ8FR/eXz/iv6fuMP371AajSEqic9Lklh+wrdKQ3Eo9d+Fvl1y4V0azjl/ZEkFPzJt984CTo
 cFA8OfsKCDqsHtm3qSUW15/sclukd0/F0kfydmlhbS9TG6jpq+OOOSKJ1fb0hn4UR2hmU+ODhy8
 mgpG8T00pMJbcmGQGas3taiUuEl3n8HLk1m4oPWm4XMsZzaoZiBuHDT/EhiyOz8T+Gqi/A6YN9a
 3U6j2DT73eHNDGT/fR7jwrUBIk6GYIv4mNaEQpUH/AP7ImSeAXV/RHv1Xy/A/OaYKWR5XPByctM
 yld3UL868qrnnFi5JeQjKrnm2Op5EKU8AcwZ0IhKq2pYKcGezaydBbgTz4i/VnYI1BgT6gCnQUH
 fR4tUH0pzIPfBD5VShg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX/G9QFs8l8hVL
 ry17Fhine+HBVmNAttxgmg4L0HL86Rht31uln5C4bZocRZaZsTd4unQYzW0qouBj7ODeqJeMCt0
 HfyczLVOJSSu8/BsxPWQaYZ5kU3yDFw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/12/26 15:24, Daniel P. BerrangÃ© wrote:
> On Fri, Dec 11, 2026 at 09:56:22AM +0000, Daniel P. Berrangé wrote:
>> On Fri, Dec 11, 2026 at 01:08:23AM +0100, Philippe Mathieu-Daudé wrote:
>>> In 2020, I proposed to forbid device DMA writes to MMIO regions [1].
>>> Paolo was concerned that this would break legitimate cases, niche
>>> but working on real hardware, the "famous" one being loading a
>>> picture straight into video memory from BASIC [2]:
>>>
>>>    DEF SEG=&HB800
>>>    BLOAD "picture.pic", 0
>>>
>>> Unfortunately there was no functional test for it. I did it using
>>> a pair of scripts to build a floppy image and test with Avocado
>>> but I didn't like it much.
>>>
>>> The question is relevant again: a fix for CVE-2026-144214 proposes
>>> rejecting device DMA to the PCIe ECAM [3], and in that thread Peter
>>> suggested extending MemReentrancyGuard instead, to cover more DMA
>>> paths. A test for legitimate DMA into MMIO helps check that such
>>> restrictions don't go too far.
>>>
>>> LLM agents cleverness motivated me to revisit the old Avocado test
>>> branch (refactor, prototype, test).
>>>
>>> This series adds Paolo's example as a test, using QBasic on MS-DOS
>>> 6.22 on the isapc machine. Tracing confirms that the floppy DMA writes
>>> directly to video memory. (FreeDOS is not suitable: it reads into a
>>> bounce buffer for such addresses.)
>>>
>>> MS-DOS is downloaded from an abandonware archive, so the test is
>>> skipped unless QEMU_TEST_ALLOW_UNTRUSTED_CODE=1 is set. It also needs
>>> mtools and a 7z tool.
>>
>> mtools and 7z ought to be added to our container images, however,
>> before that there's a more fundamental question about the use os
>> MS-DOS at all.
>>
>> I'm pretty uncomfortable with the idea of downloading and executing
>> anything from the winworldpc.com website.

We'll discuss how forks can run their upstream-rejected tests
in a separate thread.

>> This site is in rather legally murky waters by redistributing
>> proprietary software without permission. It is even more
>> questionable for QEMU to be downloading and running it without
>> a license.
>>
>> We expect users & companies to honour QEMU's stated licenses.
>> We must do the same in return for anything we use/consume.

Both MS-DOS and GW-BASIC are now MIT-license. Building them adds
lot of dependencies on QEMU-CI and take quite some time to build,
I thought first it wasn't useful enough for the project, but I'll
resume that effort to honour QEMU license.

- https://github.com/microsoft/MS-DOS
- https://github.com/microsoft/gw-basic

>>
>> So I don't think we can use MS-DOS 6 in our tests, even when
>> the tests are disabled by default.
>>
>> Do we actually need a original MS-DOS install for the tests ?
>>
>> Can't we write a simple C/ASM program that exercises the code
>> path in an equivalent way, either running under Linux or even
>> just write a tiny boot sector we can execute directly without
>> an OS ?
> 
> I've not tested its output, but Gemini seems to be able to slop
> together a ASM bootsector that looks somewhat credible for testing
> by DMA'ing a picture direct from a floppy sector into the VGA MMIO
> regions.

I have one prepared in case installing MS-DOS was rejected:

-- >8 --
tests/functional/i386: Test floppy DMA into VGA memory

Boot a sector which uses INT 13h to read a picture from floppy straight
to B800h, so the ISA DMA controller writes to VGA memory. This is a
legitimate access that restrictions on DMA to MMIO must not break.

Suggested-by: Paolo Bonzini <pbonzini@redhat.com>
Link: 
https://lore.kernel.org/qemu-devel/7e4fd726-07e9-dc09-d66b-5692dd51820f@redhat.com/
AI-used-for: tests
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

diff --git a/tests/functional/i386/meson.build 
b/tests/functional/i386/meson.build
index 23d8c216be7b..3b1fbf855f0d 100644
--- a/tests/functional/i386/meson.build
+++ b/tests/functional/i386/meson.build
@@ -1,6 +1,7 @@
  # SPDX-License-Identifier: GPL-2.0-or-later

  tests_i386_system_quick = [
+  'floppy_vga_dma',
    'migration',
  ]

diff --git a/tests/functional/i386/test_floppy_vga_dma.py 
b/tests/functional/i386/test_floppy_vga_dma.py
new file mode 100644
index 000000000000..279d40fdd1c7
--- /dev/null
+++ b/tests/functional/i386/test_floppy_vga_dma.py
@@ -0,0 +1,49 @@
+#!/usr/bin/env python3
+#
+# Functional test: floppy DMA into the VGA text window (B800h)
+# on isapc.
+#
+# A boot sector asks the BIOS (INT 13h) to read the next 8 sectors
+# straight to B800:0000, so the ISA DMA controller writes to VGA
+# memory. DOS is not involved.
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+from qemu_test import QemuSystemTest
+from qemu_test.display_vga import VgaText
+
+BOOT_CODE = bytes.fromhex(
+    'b800b8'    # mov ax, 0xb800
+    '8ec0'      # mov es, ax
+    '31db'      # xor bx, bx        ; buffer is es:bx
+    'b80802'    # mov ax, 0x0208    ; read 8 sectors
+    'b90200'    # mov cx, 0x0002    ; cylinder 0, from sector 2
+    '31d2'      # xor dx, dx        ; head 0, drive A:
+    'cd13'      # int 0x13
+    'f4'        # hlt
+    'ebfd'      # jmp to the hlt
+)
+
+
+class IsaPcFloppyVgaDma(QemuSystemTest):
+    '''Read a picture from floppy into the VGA text window on isapc.'''
+
+    def test_isapc_floppy_dma_into_b800(self):
+        boot_sector = BOOT_CODE.ljust(510, b'\0') + b'\x55\xaa'
+        image = boot_sector + VgaText.colour_bar_cells()
+        floppy = self.scratch_file('floppy.img')
+        with open(floppy, 'wb') as fobj:
+            fobj.write(image.ljust(1440 * 1024, b'\0'))
+
+        self.set_machine('isapc')
+        # The default -vga none would leave isapc without an ISA VGA
+        self.vm.add_args('-vga', 'std',
+                         '-drive', f'file={floppy},format=raw,if=floppy,'
+                                   'index=0,read-only=on')
+        self.vm.launch()
+
+        VgaText(self).wait_for_colour_bars()
+
+
+if __name__ == '__main__':
+    QemuSystemTest.main()
---

