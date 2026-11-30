Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8287C606A320
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 11:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FejEgJBh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXzZN-0001TC-Va; Mon, 30 Nov 2026 06:29:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzZL-0001Ru-Qn
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:29:16 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXzZK-0003tY-9g
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 06:29:15 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8a070755c8cso4856301b3a.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 03:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038153; x=1796642953; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ljcRkm5OLmxTyTD6W9YSgihTKxS4TZKbyH6zDcjtlQY=;
 b=FejEgJBh/ZWEi3z8O6kFhnCyauaCZwfnM3jD7NQRD3LDOUmXTU8dSQyJxjgjlTsl3B
 jjMWwdZtzkr343i0rGRGzK+yqB2z9xeh7fFROBYsTKdq/pCbp+rnImvmKsU8dYnUbmJy
 yjdI5NwBLkQ+tmtXMKrJFryZfG30GCUcbqEeOnqZTmaz93SNsTBb0qzotUkFQ6PjyCiO
 HFXAfsq2/8qVxuRIUlafZ2HoROuC5x4y6mk05oF6I0rGYtjN1kK2VNxjjO37ekGIchEK
 0u+UHTOvxsiPeyD1uTwmy82J0W499+kjJwNVvCC8Ms0oMx8z3KwAk4q/qWTXuhpaC53V
 fonQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038153; x=1796642953;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ljcRkm5OLmxTyTD6W9YSgihTKxS4TZKbyH6zDcjtlQY=;
 b=ESicEc8+0BplyrOipCJ9h2Qlpw4pKErh4f0GDXz8Ge48xtyHwzuDpsGeHr0tMPgzyD
 AiEbGyCETFd9WvA/lY5jtnWqUJIn2VKeQw9v1UfZ+6kSUKT2ckpqKV7wlVGMVqrrGBRB
 eUYg8MlOMF4QmRkUNALKmT9iK7H4wB+va0mvEobyjZoWxiJG4Pt3tipUSZNLL0wAxf0R
 rthSpdtEKO0DRspPYgim6ieiBzeJ7jFGCrbBVQ0qo+5Xdbs2kKechUfXvdWK3Q0VLIVQ
 HjODd/1XtoSecdmedlcek5DPZMoOEv13clrmo/+FYvddEzx/H1exRjqH4ja17OUE42iP
 KMnw==
X-Gm-Message-State: APuU4Z9rJ/qyxGZQlX3x87mQMb9UuSOty8hCTGhK71MHtCsnd8QrnZMy
 zJP6Z9DHOU/zjIH82TtD1sMmHxONZ7ySGgcxEXqRd+7FRduPkI4Bg58M
X-Gm-Gg: AZFdTZfzpfKHd1lFBPp+1S+MdGdWvYtDnbTHxIEe88ZREagKyu78Z+iyqefCjOv3Ztw
 YYHDwFa5ErjBP+TEkQQYt4eOQcKJh+/ehIlQaQxlWaj/XzwDwWNpCY3v1EicHtp44VSta1Psxyb
 C8EbIqA+85hSBj27Y9X316/kQ5T34YAwruYyeyAbSxAOPUntrY3I/VjltDVHKpdUg5TQ2NdysqR
 4Is5SBGIfLiA3Qp4qE+XMjWaTQgoNcWq8Z3qvR9h8Gp5kKMWmO/WY7CBWLD/wUVKbU6Y2vVKUr9
 42ypXvwCvEWzNHyLrnh3P2sdUtvxGPXTtaWuYTBp6D59rRK2k6f15tCuXrYuvHXeYvRBotXeav6
 TktFX1wAbn2n5B/OkE/6obHYzK2kY8B3wosfOS7JWQEj8EUTHtcs/fUPPLcTK7aEgt9hq1i7kcw
 esT+sHlm0/GNSBiti0XRzfOQPw+4ELt06BfWxULyq7sm525Y42VexQqCvqgXc5q6zT8/zdPUAAN
 bm1lr4Ig4G+cBqDuPhr9d9oh9j7jjaYDITrpvaBOwujMOHXIeVuhSssIT057bdg2dr45nJDEcfs
 qEBKxAqU1kVktMGpcgvvE8YJY1X85tjTB6g7snPJivB9qGy2fgJ9yNwg9dbcohWo7ePDJsm1uK/
 DUDCln1zA0q776zvboJuRT9+u9TvXdt8=
X-Received: by 2002:a05:6a20:a108:b0:3ed:bfd2:7e36 with SMTP id
 adf61e73a8af0-4014bb52e75mr38687164637.29.1796038152887; 
 Mon, 30 Nov 2026 03:29:12 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c873c1cf5bsm17628249b3a.52.2026.11.30.03.29.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 03:29:12 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/3] hw/fsi: Convert FSI devices to Resettable interface
Date: Mon, 30 Nov 2026 11:29:10 +0000
Message-Id: <20261130-fsi-resettable-v1-0-199ff0ffb3d9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqDMBRG4a3IHRswCra6FXGQx5/2iljJjSKIe
 zdth9/gnJMEkSHUFydF7Cz8WTJ0WZB7m+UFxT6b6qputW4qFYRVhCAlY2eozrdP651+WBcoR2t
 E4OM3HMa/ZbMTXPpe6LpuYY/nXXIAAAA=
X-Change-ID: 20261130-fsi-resettable-9d68bdc17bcf
To: qemu-devel@nongnu.org
Cc: Ninad Palsule <ninad@linux.ibm.com>, 
 =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the FSI devices in hw/fsi/ from the deprecated
device_class_set_legacy_reset() interface to the Resettable interface
by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (3):
      hw/fsi/fsi-master: Convert to Resettable interface
      hw/fsi/fsi: Convert to Resettable interface
      hw/fsi/lbus: Convert to Resettable interface

 hw/fsi/fsi-master.c | 7 ++++---
 hw/fsi/fsi.c        | 7 ++++---
 hw/fsi/lbus.c       | 7 ++++---
 3 files changed, 12 insertions(+), 9 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-fsi-resettable-9d68bdc17bcf

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


