Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7AD606A32E
	for <qemu-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+QNHNZS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYOZY-0005su-OK; Tue, 01 Dec 2026 09:11:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYOZR-0005sW-Hj
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:11:01 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYOZP-00009x-LX
 for qemu-devel@nongnu.org; Tue, 01 Dec 2026 09:11:01 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so6675010a91.1
 for <qemu-devel@nongnu.org>; Tue, 01 Dec 2026 06:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796134258; x=1796739058; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Fk+gJHvNuocwIzAvs9aYJIwdPPJ86mnY0Z31Mttu/Z8=;
 b=q+QNHNZSpYLlsVpI20f+JKfkSAXPqr2OYbu0JP9PsVTw1XqSgR9GZqWR26Ns2QZdVr
 BskuSJ5Nb8X8mErpg2wxzBNu5joqDH0aAEkaBgw2Z5ps49lk8GE9nO/rlXC4CTvkSJsc
 joOoA6DplifwNKz8UNDEMJmI+b8+TdZxMHVcl6FQfyGr57YqfzXqEIaPs+ICrCf3Mhgr
 a5ITF0haGSozIsGvZ4UNvYA41EbvaO8w0QMI9fklX81cpV3XKaptWoVMoxGfDRxUF3jC
 /MUT+KOyG2/7B+0t27c4h70KppXDPQoHqcZzCqAk/UdqoKesADrI7ZSi0MAT3fBDS6tq
 2hdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134258; x=1796739058;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Fk+gJHvNuocwIzAvs9aYJIwdPPJ86mnY0Z31Mttu/Z8=;
 b=RE2nHj8qRdnaKZp2nPFCqOLIUwvpnkbv8YTAtvsxU+FEc6dRsRsTC9qdpYrSVb5Ks6
 iof74POX2yTBo5bhEuWrAsMBP5UMQnuGRxspufaNLJJc+WxQQbacA8h7+tmbyiKrGuNg
 w+yJyk3my5K9s4VkqyrJRH1nwCUWHbxIGLBnaVzTZGo+yBrjBtGYY0Et+M0rUqh1gJp8
 DJI+hGFqhRViDAC67f3d33aJvJwPbMEzEtqFAUhhJgRYY/elylTt2ZLOTB/rL1kaIbWn
 ibB68pUtb4DCXQFrPwRbLcbIVfrDMH7/saMTacOiLV2IB5OXRHLcwRYGXW7O9fRIZEPf
 3gSw==
X-Gm-Message-State: APuU4Z+fuQEtYIEuDOg8x54D6sYK2ZIgHWVfyBJbzHIrRb8Ur9cM4E3L
 gz5CWDNQcgUyFvSGsOjpGlhJKtSMftb4O383Xki675JDCthkIPgiSWv6
X-Gm-Gg: AZFdTZdtD8qSSj97bo2dmaumUcT1kIOGHf1tvuBPbSDdEL+XSfC99lMXfqf1cSUT6JP
 /Lu9kDJhqX8eyr15jO82Q3GEpPJ49et/C9U0SFuSr7L8hOFGGaSn7tGHToyfyca3+zv1UZSkDSz
 sFh/HAUzw6YAcJWYmlSeO7qE/7mL/8QndOOSZJICkL2g+cShoPY9hvCMnWUtOwtVQjEMS/ZOk/T
 1gay/5OP6B2pgtU0NADccarukuFImmblrTANrCMCWunDISjdAJarYj++mAl/Og1fgXn6PSEj8WG
 2sl8Xc6FzXWG31zEHcZxOtbbrKjsXp4lc2pjPwGej/7TzH+5OnHfKJOrL1SSBsRMT4n45GSVlZ+
 brKlE/MNEP41A63463mnLpZVx3KZ5c9qYJP1UcshGJoLT8Q1Veu9om9ZF64Cj9cU6/iENEm5a+A
 WOuw5a6ADW/vflu6hd6m6I+HI6J16XowNN/4OvFf/E+ZO+wFvRWqwBJ/ubpuVR0Q6ECnH0pZyg1
 IBPvxCAQhUPcYQowYmn4ILzg5aDotKl7C1RxYWlIWcp0slKVZP56BFBZ0wLgplj7agh+r4z9yoe
 ZR9YmHVyJHQ3GcV9YgVCSUpVG2hml5OJ0BfQaGB4MGftfqSvU2hp0tQyclu++UkhIlIXFZWJJzz
 7IEhHO+2WhvjIX4wlL1IXgXgwTAcDNRg=
X-Received: by 2002:a17:90b:2e8c:b0:3ab:884b:65a9 with SMTP id
 98e67ed59e1d1-3b41c9e430fmr40520610a91.25.1796134257574; 
 Tue, 01 Dec 2026 06:10:57 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41ad0a34asm57821578a91.3.2026.12.01.06.10.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:10:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH v2 0/4] hw/isa: Convert ISA bridge and Super I/O devices to
 Resettable interface
Date: Tue, 01 Dec 2026 14:10:54 +0000
Message-Id: <20261201-isa-resettable-v2-0-9e16fad75111@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2pppiTS48j8Mi7aMMIZXOpVoC
 P8u4NrlSc49dwGhyCRwzRaINLPwOGxgThmE1g0NKa43BoOm0DpHxeJUJKGUnO9IuTwvSkQKFi1
 soynSg99H8F79WF7+SSHtld1oWdIYP8fjrHfvb3zWCpUNVHqNxcXb+tb0jrtzGHuo1nX9AiPOE
 Z++AAAA
X-Change-ID: 20261130-isa-resettable-a336900ec707
To: qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Bernhard Beschow <shentey@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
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

Convert the remaining ISA and southbridge devices in hw/isa/ from the
transitional device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), moving towards removing the
legacy_reset callback from DeviceClass once all callers are migrated
(as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero
---
Changes in v2:
- Consistently use a local `ResettableClass *rc` variable instead of
  inline `RESETTABLE_CLASS(klass)` across the series (Bernhard Beschow).
- Pick up Reviewed-by tags from Bin Meng.
- Link to v1: https://lore.kernel.org/qemu-devel/20261130-isa-resettable-v1-0-7ce9b1065b7d@gmail.com

---
Oscar Alejandro Sánchez Lucero (4):
      hw/isa/lpc_ich9: Convert to Resettable interface
      hw/isa/pc87312: Convert to Resettable interface
      hw/isa/piix: Convert to Resettable interface
      hw/isa/vt82c686: Convert to Resettable interface

 hw/isa/lpc_ich9.c |  7 ++++---
 hw/isa/pc87312.c  |  7 ++++---
 hw/isa/piix.c     |  7 ++++---
 hw/isa/vt82c686.c | 37 ++++++++++++++++++++-----------------
 4 files changed, 32 insertions(+), 26 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-isa-resettable-a336900ec707

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


