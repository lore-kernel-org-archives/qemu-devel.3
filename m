Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDE1606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bjXBYhog;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlUWEgEe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xboCQ-0000jE-Tz; Thu, 10 Dec 2026 19:09:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboCL-0000dM-NK
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:09:18 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboCJ-0005uf-9C
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:09:17 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAKtI7u1375836
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:09:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 aBMnPZr03/OCXZbxqZaXSkmq+9DLZNyXqcrFbgAWtZk=; b=bjXBYhogvxmLavX7
 0dYH1/Ou/AskimeNmQd7DSYKyyFlz5Xx05/6SiqC+96m5CPEcywHTN99xJrZVP1D
 pzNpvEubfmO2owjde+j/5JZuaIvXwZL1IwhgERInGXdVHdBD/739I0ToK1E4gOPY
 uMpO3fe83godijktjQ/Zw9mktDrLmcK0sZtRW91rLQUrQ3vIMO1T67Y7IUZWO5iq
 fOm9qsfxwccbPKXpfmvvt/iOUFqOUR/UuojwatLORM45ToUT8b2mZmzLhhuY6rqt
 P+lVoHN9S+5O5Wfjvg1d96hp9GobMQhN8fTVEzama0d2ttifXA+3tp11T889Wse4
 9TEBAg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw0jq2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:09:14 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55d2c5f10ddso6068941cf.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796947753; x=1797552553; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=aBMnPZr03/OCXZbxqZaXSkmq+9DLZNyXqcrFbgAWtZk=;
 b=YlUWEgEe5B40VEhWi4bCU16koFpbzWGBaVvZabIb80Ib8z9ouiAmMUjXqu3oFRo4j2
 jnb1cXpusNnui5nY4/P5pKhUG67CeNjaIoc7zHH5dhAxVfN+ntTMrTtpK+6RIZdTsNFK
 ZJIlcA4HbiH7LeEmxOXl9/Ow1bwI3NWZyyyPpGi6McUkG1Ty2ruC6DgFWMk9Z8YJOSt4
 bT5ZKi8+XA5XLl+apytM11bwY6cAc7hlY6uA7nWgdIg6rSh58DiWTIdpKq8NHkvU4lVR
 KrBUAljtiqV9xxUzYBuMPSlCwgMmXKmAc3ZX9ot91d39Kg/hZbrN9ZWO69mXho5Io3eA
 y0Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947753; x=1797552553;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aBMnPZr03/OCXZbxqZaXSkmq+9DLZNyXqcrFbgAWtZk=;
 b=IF1eTYB2Vt+P/wWpC0TGpVlzp5OxHzu6RGhHbO7b3d9oyI5yT1WdB/4aOazfUrAM7z
 D8zZ4kpZ85kBfbTq6Va3JxnPz5W22st9DlVxZDndtypU8icVIVb5GAQvllFFev2lwIHl
 F0fLQ7E1kbN/JOWa+8oPAaawJS7a16ln1izW6Ee+F8u0+0pAPvs3HOigZ97otaygPb9y
 t/19al/WL43RLGxS2ht0/qPrpJNKCuf9sc2OC0zFBrCT8/elntI72z4oj3WSDXuKNPDU
 wesTGx1kPqjzBQTmqugajGRBBMaQOnoE151T1ZVpWkBsUH63KHdttjPo1MSu3YvJxW53
 i2MA==
X-Gm-Message-State: APuU4Z+iPeIkxhyRGrHbQNEVTHyIihhv+u3HF6OLi6N6SV2dND0NTU4j
 pGRAyigsKMS4LB/ciamA1I3AMzCZ6hHUmxKUivYFS6vzmeQ3LuzlEWKxpYHB8UZ9Lwv+v/nbiml
 wQRijwysSIUK9NoTdcyABaHUdAZoS4unCU3gb14hbIFqjiEMOfqxSZrXKnitAdBdEw0+7
X-Gm-Gg: AZFdTZeWqYzHIwT55Y0FGumVPfo/U6+eJED85RNI/r2TLwLULSFA/6AQPaURZfcuoft
 9IFUz9qOWIT4CIg7zmxQewX+IymBAWOoH8n4YcZ5aS/GC/Njruws5quQyRSgw6c5mqYmYXAYId8
 EFJYgsr7hRbHTu/exbpLsXDNHiCJkhXN0ZNaO0beVlik8bBjtiC3UK/iGBzCqbjrEQyUulUNiZ6
 02NRwZFMszmUeQu7u0Ph3PTJL/aBnDVIsiw/U/Vbm5dxstOV1Bp2q+BWv/hlvAtKXcRtEdtfc+B
 XLcEiHMOoR6tBNDL/b+fGbbTq2siH7mki9oAkevNZcfT2dC4SwVobslIylxjtLuvZ+cASLl2o4B
 J+HF15qOBazgI0EtHQoSimy6mcKLD2W6uKHSYyOmj2rBmmJEhrRX9p65bNupkSzROR+OAJXubNe
 uWdamOGbAH6iZDhVSnSVqTk+PC
X-Received: by 2002:a05:622a:306:b0:538:684:448b with SMTP id
 d75a77b69052e-55e99153716mr21686831cf.60.1796947753288; 
 Thu, 10 Dec 2026 16:09:13 -0800 (PST)
X-Received: by 2002:a05:622a:306:b0:538:684:448b with SMTP id
 d75a77b69052e-55e99153716mr21686461cf.60.1796947752614; 
 Thu, 10 Dec 2026 16:09:12 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a47e991sm4950125e9.6.2026.12.10.16.09.10
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 16:09:11 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bernhard Beschow <shentey@gmail.com>,
 Sven Schnelle <svens@stackframe.org>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Thomas Huth <th.huth+qemu@posteo.eu>, Zhao Liu <zhao1.liu@intel.com>,
 John Snow <jsnow@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 5/6] tests/functional: Add msdos_boot_floppy() helper
Date: Fri, 11 Dec 2026 01:08:28 +0100
Message-ID: <20261211000829.3396-6-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211000829.3396-1-philmd@oss.qualcomm.com>
References: <20261211000829.3396-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX1vvVRL4S5EO9
 i90D22B3asByrIoXET7yEhr/z0nsMchl2plgF3wwxgWJyHci6nKA2UyHhqtrzuHkgI+R2I3Xac7
 GZrVojmiGWpfdZH8TCD7LL8EXlVN9tNDkMUn4s6rcR51/m8nYAgTPzMB+Eo07RcmXOUjl3Spfww
 DcLi8kqjqimy16lb06RZ1lhzYe23orbu/nmirVAbA4bIUQ0UruIVpv9O7r+Iu0e02SH7lRRucIv
 XVbfGdFfZiKAm0dFhzIgs0YaKXN7DFRxjF7jO0K+02Xr3qHRci1aAQOYhYN93J3TWgVVwN8o+4y
 uLEwodu96LFz2b+Wf2jE2uWFoiTZp5qQdiusbqtoH+EHmQ0IDhECix7Incfr2l4iA5/1jPyewQq
 +onwvvCsGUF1FGgeiw4u+e41LgqkKR4jFBp5fT7yyfuq7WHbVadCwFJcJnxmNp8z45zQBxcGW0P
 Nqyovl7prq1AA8Yn6/w==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b3f2a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=oH9qG08h6vBY1VZKSTQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 3ghLXbNx7WFgOqw-SARJgckw8AUMKm-0
X-Proofpoint-GUID: 3ghLXbNx7WFgOqw-SARJgckw8AUMKm-0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX/gZnHgXvuPSg
 /LvoXtcCOfzRVgoTt6KE1XWpV4AgA8HPweK/83D9O18/YGR6PESjX5RvbMktdNDpjNAQFB62xYB
 QPzTLobm9bbpCwwW2g8gpxQXwl0TVA4=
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

Use mtools to turn the MS-DOS 6.22 setup disk into a floppy which
boots to a prompt, with extra files.

AI-used-for: tests
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 tests/functional/qemu_test/msdos.py | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 tests/functional/qemu_test/msdos.py

diff --git a/tests/functional/qemu_test/msdos.py b/tests/functional/qemu_test/msdos.py
new file mode 100644
index 000000000000..d2996084d282
--- /dev/null
+++ b/tests/functional/qemu_test/msdos.py
@@ -0,0 +1,28 @@
+# MS-DOS boot floppy for functional tests.
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+import shutil
+from subprocess import check_call, DEVNULL
+
+AUTOEXEC_BAT = b'@ECHO OFF\r\nPROMPT $P$G\r\n'
+
+
+def msdos_boot_floppy(test, base_path, paths):
+    '''
+    Copy the MS-DOS 6.22 setup disk 1 image @base_path, make it boot to a
+    bare A:\\> prompt instead of running Setup, and add the host files
+    @paths. Return the path of the new image. Needs mtools.
+    '''
+    boot = test.scratch_file('msdos.img')
+    shutil.copyfile(base_path, boot)
+    autoexec = test.scratch_file('AUTOEXEC.BAT')
+    with open(autoexec, 'wb') as fobj:
+        fobj.write(AUTOEXEC_BAT)
+    config = test.scratch_file('CONFIG.SYS')
+    with open(config, 'wb'):
+        pass
+    # -o: overwrite the files of the image
+    check_call(['mcopy', '-o', '-i', boot, autoexec, config, *paths, '::'],
+               stdin=DEVNULL)
+    return boot
-- 
2.55.0


