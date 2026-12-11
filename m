Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78A7D606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PmCJCQPk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hzkiq/aU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xboCJ-0000Y4-LY; Thu, 10 Dec 2026 19:09:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboCC-0000UD-JC
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:09:12 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboCA-0005u6-SQ
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:09:08 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAKtT4S1376164
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:09:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wd2M9O94eoiItjPdVhhbicgpbdaMgcfi9Y59tE8SqXU=; b=PmCJCQPk3w9eAEL0
 M+C2qtmXr9HxYZa7HzqdwZXXWVpNRlG7wBhhe43VTy5fUKFmCsrDoltON+IVttQG
 tTiqnubdlcGPoGRJ7+75DYPEjczygB2mi9oBpKWrLf3iWXLLQklS55QtNTr2Bpk6
 PVBXKcvh0SD8E8RupUtUHHQgdzbSF+uubdMMLucM5jmgDoAoVds7HIicly6EcWM5
 kHWT6gp9EbU7wqkwcPN5M52BBdUPB1EcYsdnq1tnSya19ITNFnexmRcM6Z1NyHKY
 mS+fdrEFnP4XoOagF9zTe79clHXTSVoR3syRvisIeCx3ixFbp19xOAbCp943zX90
 ArI6iw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw0jpm-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:09:05 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-54af6c38092so3995381cf.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:09:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796947745; x=1797552545; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wd2M9O94eoiItjPdVhhbicgpbdaMgcfi9Y59tE8SqXU=;
 b=Hzkiq/aU2efDtB7T37e0aWtUQkbN+BjwgI1h5ibz/KNnvY7Ce+OdvWYnnfju4s1f+b
 cjZeyTZHaxX36HDdXuXSuv6vtmRGib0Un2PWZJCBwaLqsDNnmgBICN8g94pQzhtJJh/U
 MxeAuRk5dPUbjG59tv54IIKf0bqOx1yKshDpRoRalMmxe6TsxTUPF4Q5Nc3tjkOo4SsJ
 7U+PKHDug++tyZBoKjLZKYVV8Wo1ZPaqzPgDmDt4uqV+Pmvk/Z2RJnJtOMGK0H15cenR
 0sAQnty8FcrPsk8y1+Vy7UPbz9cQLozN7qUIvbfYPJRsDEPKSirK5tmrNZmYZUnI5Uhm
 CxUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947745; x=1797552545;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wd2M9O94eoiItjPdVhhbicgpbdaMgcfi9Y59tE8SqXU=;
 b=wWaDMICby/YiMD6KM975huE7uf24HLyxRh4EJ1VotyCgKxTz7e2WAsQh0oHsqBbF59
 XKMCWhm70Gupmgv8h31RzX88MTbHqfZmsYZtKUnq2dTK8iTZUzNZNM/wffhi4isVJtuG
 6i0E6FjbCW7IHxtp+EFN16mONUPuMQRt15vfPNhtMuQIm/fs3QFUaZxJYpBKspc5jFP5
 NKksK8OPMu0XJmiyzD/1t7nbpIPT70HOYIj0vdMCMuOd6PyFeB2SW18hqSpTV5tVeL2X
 e5QDNKXAD7hm9QlNf5iObJVhCGQO+mvcJ0XANiOIY/sjsbscecA3vpzE9BAt7sFoZeJi
 V2QQ==
X-Gm-Message-State: APuU4Z8hHSRwDJvBVG1frh2CdAcUeRUjDGK/lNVtGF+yfyZ9xB0S3HdT
 LsXMgBiYNhx54DX4oTaKKF3gSaCqIH+eTjRJids4ygD9h89eo0t2OPAPmo9WEMiVfk9nOkwx4yE
 SnnkS0E1gN1Tw36g22DZ2u4j5oB3O5b1o1Hq/eJYHxkOwJpQiZEdzF7cmc3lR9VJMze4Q
X-Gm-Gg: AZFdTZfMbOmK4Yle2umOnQy1fzDUzVzY9uAN6OoMi2l/XuQtoHPgBa1CzHA2lUG0zSU
 dB0o8DIY+sVNj5SfddvNdB0KWFTuRDsOXZY35PZK1AzDTdIlL6t1+LHi/71IYC609Glw486qClK
 RjT+8QLkklSRVGoREg8bcAY3T/7vzufX8gYawgW04ZpRUYh3W79ULKXv0IBUG3tXg3Qu9Wuxwrq
 JYrDGCbJu9AGzZtfxtdb35z48LJg+oSlcFR9GcEiWARJV9UyrpDQSa4K/rZLBh5944vjJ+wnarv
 dTowKRnzhRFae5+zpM35R5en/V++G7hOiLxmaD4u42H3RJrd37GHn49Y5M/nAR5jmKAiCXMRoOP
 zUDqdpsKDzrx3PjRD5oV6mNKTDODp9+I3dpKdJp2nHvf3J+BJPj3RKgQ1f2zoHpuLDmc7KPKa02
 GhlxOAsuiHoTyHMsJlqRgasXlL
X-Received: by 2002:a05:622a:406:b0:55b:d65c:665e with SMTP id
 d75a77b69052e-55e98fcc8e1mr25321571cf.5.1796947745099; 
 Thu, 10 Dec 2026 16:09:05 -0800 (PST)
X-Received: by 2002:a05:622a:406:b0:55b:d65c:665e with SMTP id
 d75a77b69052e-55e98fcc8e1mr25321161cf.5.1796947744586; 
 Thu, 10 Dec 2026 16:09:04 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3430b7315sm1485322f8f.52.2026.12.10.16.09.02
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 16:09:03 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bernhard Beschow <shentey@gmail.com>,
 Sven Schnelle <svens@stackframe.org>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Thomas Huth <th.huth+qemu@posteo.eu>, Zhao Liu <zhao1.liu@intel.com>,
 John Snow <jsnow@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 4/6] tests/functional: Add keyboard_type_text() helper
Date: Fri, 11 Dec 2026 01:08:27 +0100
Message-ID: <20261211000829.3396-5-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211000829.3396-1-philmd@oss.qualcomm.com>
References: <20261211000829.3396-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX51eqT26MKg69
 FSToQ7lhAQG1wekk1OH7p9LhVJlufeSFIVlRXfkk8s0OdHCPYNLKHTADakpahg1dpvCXgRNLwdY
 yHrE79ULljNXbdvzZfatLtsj/ivvEVdmqEVxe84PomV8+bHa+EuSbMUNKoqE/g4o+gmmkPFkujo
 6oe9F4FmKJH3jfDAPHmUl2Ea2v35QvcMKBDRoamXO3RPkFVepr4PcQQHuwOFKNLw4h7Bo7FpG3t
 mJkNJAnEiAFPfWJsHys+f2igqZT/+F4DNA/TFNTWMDINSvg5f8Cl+OxDy2CO6ahsTf3PzoTVXWh
 vpsjE7VA+Z8t/ETkkNXbnP1RpJnrakRqk2zzB60XiRRzPsyiB+muEA6Ya/9YP86M6D26d8x5swI
 9D6VemASGbVbmRNs4BCGsa10gGG02Nd0DHZqgfJOLE8KgbIZVe0ENxtn44/xvnH9jrDuYLvvCw+
 hciPfSvW3dmjzmkeQVA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b3f21 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=LagpV56ipko38_yqHOkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: Zti8HkgEVNXMhyVMwXXamyWx-CMKafQX
X-Proofpoint-GUID: Zti8HkgEVNXMhyVMwXXamyWx-CMKafQX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX0PKNL9fc8f7f
 U+/to9Y+B/B7xTAejsYJSg0qgJ2iY216ErdXCMRE4jdM1qEXBvvw9x87MH2OrNz6VisJ13sAIVW
 Dyr4yzIymppyTIToNc2/iIWO/R5jV0g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Type text into the guest with QMP send-key. Only the US
layout and a small set of punctuation are supported.

AI-used-for: code (prototype)
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 tests/functional/qemu_test/input_keyboard.py | 24 ++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 tests/functional/qemu_test/input_keyboard.py

diff --git a/tests/functional/qemu_test/input_keyboard.py b/tests/functional/qemu_test/input_keyboard.py
new file mode 100644
index 000000000000..09641b9586b9
--- /dev/null
+++ b/tests/functional/qemu_test/input_keyboard.py
@@ -0,0 +1,24 @@
+# Type text into the guest with QMP send-key, for functional tests.
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+# Characters typed with Shift, as the qcode of their unshifted key
+SHIFTED = {'&': '7', '"': 'apostrophe', ':': 'semicolon'}
+# Other characters that are not a single letter or digit, as qcodes
+UNSHIFTED = {' ': 'spc', '\n': 'ret', ',': 'comma', '.': 'dot',
+             '=': 'equal', '-': 'minus', '/': 'slash'}
+
+
+def keyboard_type_text(vm_handle, text):
+    '''Send @text one character at a time, US keyboard layout only.'''
+    for char in text:
+        if char in SHIFTED:
+            keys = ['shift', SHIFTED[char]]
+        elif char in UNSHIFTED:
+            keys = [UNSHIFTED[char]]
+        elif char.isascii() and char.isalnum():
+            keys = ['shift', char.lower()] if char.isupper() else [char]
+        else:
+            raise ValueError(f'cannot type {char!r}')
+        vm_handle.cmd('send-key',
+                      keys=[{'type': 'qcode', 'data': k} for k in keys])
-- 
2.55.0


