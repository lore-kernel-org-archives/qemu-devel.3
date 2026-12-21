Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5159B606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 15:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0OIYE0w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xff37-0004GK-On; Mon, 21 Dec 2026 10:11:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xfa0u-0001A3-DU
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:49:04 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <iush.wrk@gmail.com>)
 id 1xfa0s-0005yb-Rt
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 04:49:04 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38ab585c86aso1128702eec.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 01:49:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797846541; x=1798451341; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ll0R9Iu5fJ0c9ZUoVcCM7MLRqmWq40J7Rt7LKGTCERY=;
 b=X0OIYE0wTTH3BAAerdB2XDGPB3MdI00EaZhxoVCQT8+r4s7Wkt7x9xjvuQxnao2Dg3
 vZDRPhT1oOoOFmQAPZq/JsJf1xSCHEij2+m2sragWU3f2PlXTF+8w+IE8doQC699vKWz
 03mW9IDl8/R0/2uUE9rPt1Okve2upaKYfTlxRb/Xxi0klrZDyOl3WQkDn8jvvdLnYM9g
 qK1fiDoezp73E2M/1pa+SHHyK+5qbpWwqaYheUZGVMadwhTLqBefpl0+rLLhpBCI6ELv
 bU0QO11fg+ggogD20OLx6GeDLu6tpmY89DlieaJ++Wy7lq2+k8VdKeDgU1utS7W/zbdB
 3plA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797846541; x=1798451341;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ll0R9Iu5fJ0c9ZUoVcCM7MLRqmWq40J7Rt7LKGTCERY=;
 b=ene0mto7sa0dXwjeAI+sHxzGG9MJ8LZWXNxFay2nd6s0LAZzGo+vMMH4DVsUA4ZeVg
 w7Ya+6p94fycze+EG7ZlO4esuwlkZeRiDVTtq/aqCjLGu0QE/iJBJuhjPkExg5h7/agj
 N9TEZf0P1CsZ04KMhoIEhAVcTOBozvmKi8HpUYH6ciDBf72+ye9S+ej4sTCsPsR2AYkc
 FjJ90ClfeG5AHYXK2YsSDj0SCY/hIJ+ds7MveKKUWcOVngumy4Jwdb/Ayz9F+tde1YfE
 xsFurUFFDAgNuc8maf7pRhGwcrgELP80ogBGi5ZBPZ1ZgDyxh10lF3uPtKnacnZ7oSb5
 sGJQ==
X-Gm-Message-State: AB4q+uE+mXQNbYa13fK1DGhSAnZVo6R9A1YSVGNMuIxeBvXJKPSu5jQU
 0GTPT3AwiAECqUpqFbONwPYwahxmuvOnQEJHLwAgvTed2IFEv9DuuK99kCYCJtdL
X-Gm-Gg: AZFdTZfBA6BP1YSomLzaa2BLNyQ8demo07lOV2Mac4JQCxnegkSm+43hEJJNaqqvqjh
 9dWdDpKb840utSEcqXhZN68/n0xaKhK/WEnE28yRkNpfB8mQI3BmPJAKCDoa1amxPGxLI8OQdjC
 vOESAkemjHQi1hjOGYEQ9cMyD3PlRI/FoFbFhkqhdOM7UIaosZ4dhFckoAdKZInQH39xnBam2as
 lgk/1gVORdQ4xLuuUn8lMJP/hY5FmQCGuUTKn3MSezRCBCprEpGTBALvmGlvVXYitFyDEhYdDmP
 EdqFMdTsiSggfaFdY5VnLGBTgoas6lZ/ZXeXAinCTMDaVGFh3mgGBEP4KAknw1J+85FaQNJdV99
 uj60xOgj/YaGsesIM5fgfjSWtE/wOR6o8p2u1BH9rUlsdI2y0ag16T6vxnCZaS3aouohVDWpvpa
 gKkV5qf1DcqMDn5af/v6iS5mQ7QSRl67GVRQsSDqE36fGLs4aHcG3PjWPW4h1OvACqKU0bmQXbO
 NbqUoYeVu0YuM3w/SH3k4gz0bMzqXepoFdaAYtiAb6+L/+Nd45o7gyU2653Jy2TkVl4DdL304zc
 2QoQuTTa1xlOdxPbQ2MMJCSUePFyXS1uCtTYJjhP2zJC4Zb+AE0ji87ttd/ryOs9owqDj4y++e9
 joeYEz54cYoiKCZALzpCccci1RxWQSredWlB4cTVNB0VRTs5NQotpNUwrn0+Ys49MyApIeQ==
X-Received: by 2002:a05:693c:2295:b0:36f:4981:da16 with SMTP id
 5a478bee46e88-38a9a392ee6mr9628781eec.25.1797846540640; 
 Mon, 21 Dec 2026 01:49:00 -0800 (PST)
Received: from t14.dsi.edu.net ([14.99.167.142])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a338226sm23279855eec.14.2026.12.21.01.48.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:49:00 -0800 (PST)
From: ahhyoushh <iush.wrk@gmail.com>
To: qemu-devel@nongnu.org
Cc: mark.cave-ayland@ilande.co.uk, atar4qemu@gmail.com, pbonzini@redhat.com,
 marcandre.lureau@redhat.com, berrange@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, alex.bennee@linaro.org,
 ahhyoushh <iush.wrk@gmail.com>
Subject: [PATCH 0/2] target/sparc: Fix directed rounding in FNADD and FNHADD
Date: Mon, 21 Dec 2026 15:18:14 +0530
Message-ID: <20261221094816.2005534-1-iush.wrk@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=iush.wrk@gmail.com; helo=mail-dy1-x132d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:11:31 -0500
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes incorrect directed rounding in the SPARC VIS3
FNADD and FNHADD instructions in single and double precision.

I discovered the issue while testing SPARC instructions in Rizin:
https://github.com/rizinorg/rizin/pull/7507

The first patch corrects the order of negation and rounding
according to the Oracle SPARC Architecture 2015 specification.
The second adds SPARC64 TCG regression tests covering all four
rounding modes and FSR exception flags.

The regression test fails on unmodified QEMU and passes with
the fix. All 116 tests in the configured Meson suite passed.
AI assistance was used in developing the test cases and
verification tooling.

Bug report:
https://gitlab.com/qemu-project/qemu/-/work_items/5232

ahhyoushh (2):
  target/sparc: Fix directed rounding in FNADD and FNHADD
  tests/tcg/sparc64: Add FNADD and FNHADD regression tests

 MAINTAINERS                   |   1 +
 meson_options.txt             |   4 +
 scripts/meson-buildoptions.sh |   2 +
 target/sparc/fop_helper.c     |  28 ++++--
 target/sparc/translate.c      |   6 +-
 tests/tcg/meson.build         |   1 +
 tests/tcg/sparc64/fnadd.c     | 167 ++++++++++++++++++++++++++++++++++
 tests/tcg/sparc64/meson.build |  21 +++++
 8 files changed, 217 insertions(+), 13 deletions(-)
 create mode 100644 tests/tcg/sparc64/fnadd.c
 create mode 100644 tests/tcg/sparc64/meson.build

-- 
2.56.1


