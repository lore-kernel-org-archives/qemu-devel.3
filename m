Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14206606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 21:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QRONXCgp;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YIEkJ9i2;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=YYhJyaGd;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=RgiYbmad
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xefI3-0003rI-R5; Fri, 18 Dec 2026 16:14:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xefI1-0003qz-SM
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:14:57 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xefHz-0005XK-UW
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 16:14:57 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id F30911F82A;
 Fri, 18 Dec 2026 21:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797628491; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=03smgNo0k2EHiTZ1+1o3QchtL9A3wtvVmXEzpBar33w=;
 b=QRONXCgp3EaiziA/SdUz9UWUb6/58oeM0FkWQkdl1PGWbF28eK4zCv5yVzf0b01s0i9PTs
 gGhOiy4xbIUw3jddFSSuV5GCwNfj2iWxcN25JIlkrkAqZFBSoQv/yQwg45v9kEbCzEJPeD
 2OT+X5jEPO+5rPqVvcOEhi5ePI4bn7w=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797628491;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=03smgNo0k2EHiTZ1+1o3QchtL9A3wtvVmXEzpBar33w=;
 b=YIEkJ9i2gSJbDP6IFM8IhnJgd41i31UnLF4/gacXb1txUX21pRD270cV7YLt3ULBu1oRxi
 557UfbeSVJJzRbDw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797628489; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=03smgNo0k2EHiTZ1+1o3QchtL9A3wtvVmXEzpBar33w=;
 b=YYhJyaGd5a4pX4gXk3/y3dKvrqtBcEkZiloBaWEzt1tkA+PkHiI4L264IA56E4xKfoqiAz
 TxKi3yS1k4k6emvhpgzXbmmEoTJvPX/p18xS6ar6T7gMB4mCoSHQsGJj9zZWsRTyV37GRC
 HsD1p7CFjuJkgj/ta7jwzw4gMB+Uqcs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797628489;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=03smgNo0k2EHiTZ1+1o3QchtL9A3wtvVmXEzpBar33w=;
 b=RgiYbmadO62PaU2W+HigVM+vztmo2aYZsDCUePN+X6YYGvZBeYZw4jB9w+3HEaoFG5JU5S
 y2/4zgDQuLOveKAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 215E7134F4;
 Fri, 18 Dec 2026 21:14:48 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id nhuGKkiiJWtuAQAAD6G6ig
 (envelope-from <farosas@suse.de>); Fri, 18 Dec 2026 21:14:48 +0000
From: Fabiano Rosas <farosas@suse.de>
To: qemu-devel@nongnu.org
Cc: Peter Xu <peterx@redhat.com>
Subject: [PULL 0/3] Migration patches for 2026-12-18
Date: Fri, 18 Dec 2026 18:14:39 -0300
Message-ID: <20261218211442.1328157-1-farosas@suse.de>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-12.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; MID_CONTAINS_FROM(1.00)[];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 RCVD_VIA_SMTP_AUTH(0.00)[]; RCVD_TLS_ALL(0.00)[];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; RCPT_COUNT_TWO(0.00)[2];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; FROM_HAS_DN(0.00)[];
 TO_DN_SOME(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:2;
 envelope-from=farosas@suse.de; helo=smtp-out2.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit fed0d8d56bfb507efe66c757cd0b8e41dac3e61f:

  Merge tag 'misc-next-pull-request' of https://gitlab.com/berrange/qemu into staging (2026-12-18 08:36:06 +1100)

are available in the Git repository at:

  https://gitlab.com/farosas/qemu.git tags/migration-20261218-pull-request

for you to fetch changes up to b8773a265f11daf572453849ddd3cefeede9398d:

  tests/functional/x86_64: fix race in NVMe live migration test (2026-12-18 10:43:07 -0300)

----------------------------------------------------------------
Migration pull request

- Documentation update regarding security
- Const-ifying VMStateFields
- Checkpatch rule for const VMStateField
- Fix for NVMe functional test

----------------------------------------------------------------

Alexander Mikhalitsyn (1):
  tests/functional/x86_64: fix race in NVMe live migration test

Fabiano Rosas (1):
  docs: migration: Clarify the security posture

Philippe Mathieu-Daudé (1):
  migration: Ensure VMStateField compound literals are const

 docs/system/security.rst                      | 46 +++++++++++++++----
 hw/acpi/generic_event_device.c                |  2 +-
 hw/char/max78000_uart.c                       |  2 +-
 hw/char/stm32l4x5_usart.c                     |  2 +-
 hw/gpio/bcm2838_gpio.c                        |  2 +-
 hw/gpio/pca9554.c                             |  2 +-
 hw/gpio/pcf8574.c                             |  2 +-
 hw/gpio/stm32l4x5_gpio.c                      |  2 +-
 hw/i386/amd_iommu.c                           |  4 +-
 hw/i3c/dw-i3c.c                               |  2 +-
 hw/intc/hex-l2vic.c                           |  2 +-
 hw/misc/aspeed_ltpi.c                         |  2 +-
 hw/misc/aspeed_pwm.c                          |  2 +-
 hw/misc/bcm2838_rng200.c                      |  2 +-
 hw/misc/riscv_cmgcr.c                         |  2 +-
 hw/misc/riscv_cpc.c                           |  2 +-
 hw/misc/stm32l4x5_exti.c                      |  2 +-
 hw/misc/stm32l4x5_rcc.c                       |  6 +--
 hw/misc/stm32l4x5_syscfg.c                    |  2 +-
 hw/net/i82596.c                               |  2 +-
 hw/net/npcm_gmac.c                            |  2 +-
 hw/net/npcm_pcs.c                             |  2 +-
 hw/sensor/adc128d818.c                        |  2 +-
 hw/uefi/var-service-core.c                    |  2 +-
 hw/uefi/var-service-policy.c                  |  2 +-
 hw/uefi/var-service-sysbus.c                  |  2 +-
 hw/uefi/var-service-vars.c                    |  6 +--
 hw/vfio/cpr-iommufd.c                         |  4 +-
 hw/vfio/cpr-legacy.c                          |  2 +-
 hw/vfio/cpr.c                                 |  4 +-
 migration/cpr.c                               |  4 +-
 migration/vmstate.c                           |  2 +-
 scripts/checkpatch.pl                         |  6 +++
 target/arm/machine.c                          |  2 +-
 target/i386/machine.c                         | 10 ++--
 target/ppc/machine.c                          |  2 +-
 .../functional/x86_64/test_nvme_migration.py  |  7 +++
 37 files changed, 95 insertions(+), 56 deletions(-)

-- 
2.53.0


