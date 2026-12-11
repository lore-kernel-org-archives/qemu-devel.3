Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CACD606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DTkCApyU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EJ1O26w2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xboBr-0008St-Mp; Thu, 10 Dec 2026 19:08:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboBi-0008S1-VP
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:08:39 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboBf-0005rW-Vg
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:08:38 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAIKuia1282486
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:08:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=xFqU3XVj9FW7e/qLG2O7E4
 b7ms7UA9OJKkJAIky28Bg=; b=DTkCApyUyI14LnQmcGYP5sRJ/ht3o6kjJVPZl8
 FiUb26FxYzq1jVaqNv1XpyoHH9acFLq8KmN3Hyp5r1gFLgzn3zZAAN1GZYherseX
 33/xq+k3UMfI4xF7g8NLXB5ZHfj/MfL1EOTX6+UjN9GXTqZnlRckfKqlaphJn8vR
 ont6wimJwm9eH3XaRBumh1UxR1eK8R171LMU5Uw/SqqUmrdWdApAGMIeYALGoqSB
 gBPetfUz6yRLFbYVBDTidFADYMEbdsrIxaV2UzynwRJYVq3d6p9/aFMMsqS0kG3p
 lveQD099AwPkzoY9ukKQOrJ+NOKsKUFTmClt+5GGs0Ju43lg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw16avuw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:08:33 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55d53d0bd3dso825781cf.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796947713; x=1797552513; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=xFqU3XVj9FW7e/qLG2O7E4b7ms7UA9OJKkJAIky28Bg=;
 b=EJ1O26w2hUk6xEw0NesN7kh3uhPAP11iz1W9bbW5XEYxma5dbtQ4ahpsCDliTGqVQu
 Yzzz+D+EoTYXJOeswQhlYv6pFjGPk/ocQ6Ma7C4atXUQ5vy2nMK1U7Y3E5aO2bBscFVY
 fr30KUTtfGjet/vKlTBu2+Sz16p8g9hFWXRDvzZQ7DQoLbGMLLjAgLYgFo9SEha695K+
 QEGS2+a9BphvQZEfRQUmSLwMa/uLgM2SkowsyQ7uEOawg5FmsN4Hr7IFzb1jqygW22cD
 bVKcqEGlqP0fR1ys7rFQLV2PIDCOdRMh59Y6TT5KauzRzsgwXff3hEfdCTnd+BeYNji2
 Zqdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947713; x=1797552513;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xFqU3XVj9FW7e/qLG2O7E4b7ms7UA9OJKkJAIky28Bg=;
 b=Q8yODuN2RZVvVamiUBYAKgEe2KCJFFCwhpCUTYgqkMgGqBdBKtLvEdGQMPl1dfutO7
 jek4OlORjBkgftaJ56b7nUSY4PScmPERf7kkasfSmdygs1cynAqA/LKwyqY6PalsDoCo
 542zQicMo46khdSe0QDxQQdXhjO1ay5bodvI6HAs7lGlFE3WfLqVKYt5hM6TipTuusDX
 1zOySfiUI8AVo1XFzhdUEnQbIm9bJvtaFyotXyDGdkoNs1sy4d8jRacKmXGmqkYBWn1F
 6mTkHif0ry4A0V8FkPHoyrDfyvQXhFFljU/CunXrXr+tSopnoKsWhlmGPNR1mqtycjsJ
 qX/g==
X-Gm-Message-State: APuU4Z+1hp3d6d1hssGhxrOU/PRVycE1YcDV8DrUkaEOYuTqjQEKLLFQ
 tARyFcLDXOJ/g5VmC9fqUqbIm4Q11G3QCDYx5mMstFKgbZR5f0sU6em5tVNLAdD+gJDH+1BK3JX
 IDFTxVhAWt70HQKN6wT1kjJI/A/9q9mfzxuh2tbjb16bD6UXpP3RRCrSYFbsksJ0a51IJ
X-Gm-Gg: AZFdTZdRXPi9L48QFSfPZhhJcKjU1M1jKWEFb5E+Y+85BoAtBwfJ6oBVnpDz2YWSdrq
 I/oguUrHOzsGSHo/IAZNhcW/5n5fkMMYgaioMtAaPcI0ArKSt+H2+/ATBGvzrAMuYH4NMHpxr6G
 JqP4igdQSEBjKVxcoLTEBUy0wBMVvempoEVolqPsf5/UplZjQ8fhWQ0b5gB+pAY8hX9O6XDe6zG
 zRm5ZHLhit7L7M8JJppfH8WXzSEy+1YhzuOwwIPoljcB8y63DuZKOFv6ya4lk3lUFvzBaCe1FVk
 wxlg0fKipFkHhFF/Lu/OSbPknhbJoviJNyiyURZfbSjEDzhJ+iddo4d+ZV0o0LmC8vv7apGj6Zh
 huL510afo2LZNiazSiY1z5F6eNNpSTI2FW8HExBhB2eiUwmkidFRkgIpQ/9gNH5jPDs23ERhej+
 k+7q7irUvcIxUolLMPaIaPgVxE
X-Received: by 2002:a05:622a:1f09:b0:55d:8484:6506 with SMTP id
 d75a77b69052e-55e9a9a0c4fmr11256761cf.27.1796947712555; 
 Thu, 10 Dec 2026 16:08:32 -0800 (PST)
X-Received: by 2002:a05:622a:1f09:b0:55d:8484:6506 with SMTP id
 d75a77b69052e-55e9a9a0c4fmr11256471cf.27.1796947712028; 
 Thu, 10 Dec 2026 16:08:32 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4d7a70sm5220235e9.14.2026.12.10.16.08.30
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 16:08:31 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bernhard Beschow <shentey@gmail.com>,
 Sven Schnelle <svens@stackframe.org>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Thomas Huth <th.huth+qemu@posteo.eu>, Zhao Liu <zhao1.liu@intel.com>,
 John Snow <jsnow@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 0/6] tests/functional/i386: Test QBasic BLOAD into VGA memory
Date: Fri, 11 Dec 2026 01:08:23 +0100
Message-ID: <20261211000829.3396-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfXyBQxirYeoJNJ
 wEzyniebcrt627C7y8EfbWIEJx1VQtld4StDshhrfJpFmNZe9HQPu1aPvfml5K0+tK9U+O8l7se
 trOawJ/VAuwbVl2tiwiDz6+BqROLbhc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfXzl9ObcvxyOoS
 awQPxfDXeNfAhdL9jSpGr/Qm3wTnBwKWlFb6X+eC5lCAxCxYTcBUX48uwXQwkXQHypgQk4l63no
 sVxQbylg+Dl1DC+Qzu8CrGMMFYrkRpPFthUv5PhVF0Wkz797zpsKroaCXRQBNpn6aOAxPlWf/6k
 62Y9GMacfh5fRrE9yI8RhC/Uf/8slEnJWwtJqtev0HDNG7Smm5sAweg2pspAW0Hit2XTw4aASxz
 8Z7u//C61clY0DBdPsBB2gLfdWekXgI6DAsv4IhmgCSUNplPDFWsooOsUPX/tCYKpqi67PbFA3v
 x/9SFXNQ107qvTFCb96wKB9LLzw+Ye3MgpO+9AccsbzG3xALPnjwK9LzcvMQhVgVK7Ou0Dwx8dG
 /+3t9lsauM/hB+Sdo5uhwOt8+uGg5PpGhE31EUWaAWkNDXvpjDiyGp7jywzO9/dnPghuROvSQyj
 V80vmWR4SaAGWStcDpg==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1b3f01 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=qiYml6bdxY149Q9BSi8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: aAFUQYLjyF60oljTeedxrHs09IdKc0B7
X-Proofpoint-ORIG-GUID: aAFUQYLjyF60oljTeedxrHs09IdKc0B7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In 2020, I proposed to forbid device DMA writes to MMIO regions [1].
Paolo was concerned that this would break legitimate cases, niche
but working on real hardware, the "famous" one being loading a
picture straight into video memory from BASIC [2]:

  DEF SEG=&HB800
  BLOAD "picture.pic", 0

Unfortunately there was no functional test for it. I did it using
a pair of scripts to build a floppy image and test with Avocado
but I didn't like it much.

The question is relevant again: a fix for CVE-2026-144214 proposes
rejecting device DMA to the PCIe ECAM [3], and in that thread Peter
suggested extending MemReentrancyGuard instead, to cover more DMA
paths. A test for legitimate DMA into MMIO helps check that such
restrictions don't go too far.

LLM agents cleverness motivated me to revisit the old Avocado test
branch (refactor, prototype, test).

This series adds Paolo's example as a test, using QBasic on MS-DOS
6.22 on the isapc machine. Tracing confirms that the floppy DMA writes
directly to video memory. (FreeDOS is not suitable: it reads into a
bounce buffer for such addresses.)

MS-DOS is downloaded from an abandonware archive, so the test is
skipped unless QEMU_TEST_ALLOW_UNTRUSTED_CODE=1 is set. It also needs
mtools and a 7z tool.

Patches 1-5 add helpers, which may be useful to test more things under
DOS. checkpatch warns but files are covered in the 'Functional testing
framework' section. Patch 6 adds the test.

Tested on an arm64 macOS host.

[1] https://lore.kernel.org/qemu-devel/20200903110831.353476-1-philmd@redhat.com/
[2] https://lore.kernel.org/qemu-devel/7e4fd726-07e9-dc09-d66b-5692dd51820f@redhat.com/
[3] https://lore.kernel.org/qemu-devel/f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@redhat.com/

Philippe Mathieu-Daudé (6):
  tests/functional: Add 7z format to archive_extract()
  tests/functional: Add VGA text screen helper
  tests/functional: Add VGA colour bar test picture
  tests/functional: Add keyboard_type_text() helper
  tests/functional: Add msdos_boot_floppy() helper
  tests/functional/i386: Test QBasic BLOAD into VGA memory

 MAINTAINERS                                  |  1 +
 tests/functional/i386/meson.build            |  1 +
 tests/functional/i386/test_msdos_vga_dma.py  | 83 ++++++++++++++++++++
 tests/functional/qemu_test/archive.py        | 18 +++++
 tests/functional/qemu_test/display_vga.py    | 74 +++++++++++++++++
 tests/functional/qemu_test/input_keyboard.py | 24 ++++++
 tests/functional/qemu_test/msdos.py          | 28 +++++++
 tests/functional/qemu_test/testcase.py       |  2 +-
 8 files changed, 230 insertions(+), 1 deletion(-)
 create mode 100644 tests/functional/i386/test_msdos_vga_dma.py
 create mode 100644 tests/functional/qemu_test/display_vga.py
 create mode 100644 tests/functional/qemu_test/input_keyboard.py
 create mode 100644 tests/functional/qemu_test/msdos.py

-- 
2.55.0


