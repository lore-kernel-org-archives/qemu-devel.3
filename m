Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A99606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 00:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ey4IjJaC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YOrUoK2/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xboCA-0000Pp-Os; Thu, 10 Dec 2026 19:09:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboC5-0000OA-U4
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:09:02 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xboC4-0005tY-7q
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 19:09:01 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BANcXHP2175069
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:08:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 VjRYuG92yMz5FAo1ukWlRSLxXz5HRyGaftfEoYHHGjk=; b=Ey4IjJaCYUz/NPQj
 rzFarSeSouNjZHNjSw1C4vljJIjaFMBNej2Hu26G05bKNBKf1juY6MXgIxAQHr3z
 kiG6+FxaltWVlbLr6njnCbi85/MAyN+dpurwexu0E/ZAvFKZxn4Xfa+OKPPZXfvT
 FJ09+OApE+uD1I7Zp/3E/LagnCPBQ2b7CKNWoR3dG2P6UYdsY9arbkOF+cSrWVUc
 7F8Y/Nq0z909HRYKw3g4R+sXRLTa4Z+SFl8IPVxdDGBBiqnRuL1fUNyiDxGCJ778
 31Jzneyi1P0P256yMBRsZvxybtojPgxbb9tN6X+/TIuGw/3ejWQasU/bMDt8uS0Y
 /W10zA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb82md-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 00:08:57 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5383d650f2dso7827351cf.0
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 16:08:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796947736; x=1797552536; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VjRYuG92yMz5FAo1ukWlRSLxXz5HRyGaftfEoYHHGjk=;
 b=YOrUoK2/ZbiBANhtoMUS9eNsEgtkdbo7lKoVDh2BvtAlLsvS01fn2HXbZK4LNmHB+C
 tGdzN7XV6oerstpUXsDIrjfsYD+RhrVGbDrg1ibh4Spzz/PwYGH1RHq0mU6wXULyrIVR
 GX4pnYfDkzCO01ldJdMtW32KCLZ5Qgw9xXATZvWox5TVR4IbuDdO/povFCenyIbYQURy
 1ks7Dab82+Ziy+wOchkzMTHjmOlmu64qtTmF9ZXrabFaVpqChk0HC0y28fdEegBk5kxr
 ZSAX1um10Hz3k3YXHkxIHOz6cRhf46xf565crOJ62cweDRe6KscXLXkTeTR4oTse2cZv
 hJQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947736; x=1797552536;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VjRYuG92yMz5FAo1ukWlRSLxXz5HRyGaftfEoYHHGjk=;
 b=rrXdnf8KGoH/kBk9E1zdt5X50ZC4iJR3jw9T9eIssUADrlK1XTvfxrnegnAYGaV8iZ
 pR51L8u5R2NKl333WFdy/xni9jlTOMYZ9MK2V9b01Y4N9Z3I+CR4tP8KJopTMeIeVOnT
 fBT0ps1ry/3RTJvSGA2qoIj7LUSToSwiDbJ6OZ+kJDYeQdZZoYsMXq6Ch/8eekdu7L/R
 +t3GFT4ATcU69APixRnKDrTnCkARgLck1HU+waG2fOP0ntx+KYEqcpJJfXtaxUvB1pSo
 mXx38NytQQaabO7cKXgyoohny5IVzlCfuVPiSUmy9l5IhE0WG7BIVFAUcyTt8+hq0fVq
 gLlA==
X-Gm-Message-State: APuU4Z9NpZF4xz6VxmrexGQ54TRHfeuY0CntlMeB5Q2DT6VPGoEEw5A4
 09eybtaDFToftZsx0bAHfLtBZfoPLIoJHHnrggDgJ1CH2TWn3ra7l0ojzHTIVfczrdYQof70Xey
 3gvhLyoLiiXpK/N0kKpoN526t0q7YlzEE8WWjWhSBlfAWcNs1ovcCdL7L6rBdfV9BN8td
X-Gm-Gg: AZFdTZdS4BuYsHM/5v5m8Ln4U735Zhmw0aGlFVfbnxoFBvpDWyVkaZAVlumo1/GUdHJ
 kvPmWFyyrnr89TfB9kN4M4v/HjdnPftzurrs/n5jmtwZF0BREbA6JUNSp1Zte+gm27VD5wSofsI
 yhN/uXPUQ8HFF/6Ru0B9ruspoLXo9NWYivEnX0U9dMz6Mdmg/WwJQK7vGqoYRCtGg280F8wtI5Q
 PW+dKZxN2Qfd4KjmdBZfHqX0Gisie1iAKzscOifOnRjqnriXgoAboj0VM0lRbh/8s0RJrUwhxQr
 SvnDnmPRT4kU6eN5SxYGkVZyumYVlXmal1h6IilH3aUv9qW46PF10dzB7I508jh/mU+gAQpftwY
 48UWm2uYFRG2jlT8ug4s81hJYZELdOyG/bdqb0fdlJW71zwNiNHIyHi8h03ZvpA953Wx8xyHd9X
 pAHYQWSvi5RInm4dJcww+QWslH
X-Received: by 2002:a05:622a:408:b0:55d:6cfa:3e78 with SMTP id
 d75a77b69052e-55e991e066dmr21483281cf.34.1796947736552; 
 Thu, 10 Dec 2026 16:08:56 -0800 (PST)
X-Received: by 2002:a05:622a:408:b0:55d:6cfa:3e78 with SMTP id
 d75a77b69052e-55e991e066dmr21482821cf.34.1796947735933; 
 Thu, 10 Dec 2026 16:08:55 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34290baa3sm1552145f8f.46.2026.12.10.16.08.53
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 16:08:55 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bernhard Beschow <shentey@gmail.com>,
 Sven Schnelle <svens@stackframe.org>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Thomas Huth <th.huth+qemu@posteo.eu>, Zhao Liu <zhao1.liu@intel.com>,
 John Snow <jsnow@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>
Subject: [PATCH 3/6] tests/functional: Add VGA colour bar test picture
Date: Fri, 11 Dec 2026 01:08:26 +0100
Message-ID: <20261211000829.3396-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211000829.3396-1-philmd@oss.qualcomm.com>
References: <20261211000829.3396-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 39hnPXDK_Q_rdyfa1T9kHi1zvL6t-dEC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfX4bhQ103bnMHN
 zIoBCq4q5Z9FByTa2THVc07g3vbCFfkrdAeHQdTwzRO9dccwd6OlvOLEak851m33SOsZfGdPI+v
 XFtRxoRaTfC2B7JARYVHF9No37iW2B5DnGVnoVD4qIVWmGGhlbTrN9o0ilZkB5L4AJFI3SYoMa2
 Hisv+NOUijwVh0v+8WhBXG3EpJT9/a8TjmdmLCvDD+pOm82QNsGCdoItDICNV6Qky4cRpD8aAC+
 WD/38wfeKId6C/m9jVuqISOgABQ2Ay5U2GZn838KIEndhq3mavNYsWEsAUyVilYeu90xEAJo5SH
 QmNHDipU7J17gyyjSt6kBidVKMcYc8hT0IWJijckQaGOjw3YNBm0cPzag3wO5HSIRBKeFyeUk6w
 8K6tAOke+OojzpAGj/HEIhlRgbDlUQJDyW8g077D527sUDkuWuxRSj8wMya4sbxC680l1j0g5E5
 0RtclvjHxYeMGp89GSw==
X-Proofpoint-GUID: 39hnPXDK_Q_rdyfa1T9kHi1zvL6t-dEC
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1b3f19 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=LagpV56ipko38_yqHOkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAwMCBTYWx0ZWRfXzi0iZ6kdMmzs
 pS0nF51yzHxmN6Aa/UX2O3KRavc+ebDlY+zvB3nPGDyvLY1co2dh3cUZFRdaJc8yKZg7lLwu1mh
 ANgBTueXrIeLQ+weoBnpUJYZGQ5vF7g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add VgaText.colour_bar_cells() to generate the picture, and
wait_for_colour_bars() to wait for it on screen. Only background
colours are compared, as the guest prints over the characters.

AI-used-for: code (refactoring)
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 tests/functional/qemu_test/display_vga.py | 25 +++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/tests/functional/qemu_test/display_vga.py b/tests/functional/qemu_test/display_vga.py
index a1c487cd6ca6..0b1f1c9bbb77 100644
--- a/tests/functional/qemu_test/display_vga.py
+++ b/tests/functional/qemu_test/display_vga.py
@@ -47,3 +47,28 @@ def _wait_for(self, is_done, what, timeout):
                 self.test.fail(f'timed out waiting for {what}, '
                                f'screen is:\n{screen}')
             time.sleep(0.5)
+
+    def wait_for_colour_bars(self, timeout=60):
+        '''
+        Wait until every cell has the background colour that
+        colour_bar_cells() gives it. Characters are not compared:
+        the guest prints its prompt over the picture.
+        '''
+        want = self._backgrounds(self.colour_bar_cells())
+        self._wait_for(
+            lambda: self._backgrounds(self.read_memory()) == want,
+            'colour bars', timeout)
+
+    @staticmethod
+    def colour_bar_cells():
+        '''
+        Text buffer content of a test picture: spaces whose background
+        colours form 8 vertical bars of 10 columns.
+        '''
+        row = b''.join(bytes([0x20, (col * 8 // VgaText.COLS) << 4 | 0x07])
+                       for col in range(VgaText.COLS))
+        return row * VgaText.ROWS
+
+    @staticmethod
+    def _backgrounds(cells):
+        return [attr >> 4 for attr in cells[1::2]]
-- 
2.55.0


