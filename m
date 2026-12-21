Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2892606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FBmd6TxT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+0XbUfkT;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=By2vLmwH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+YCY6goC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfeqi-0001bQ-Nj; Mon, 21 Dec 2026 09:58:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xfeqe-0001aT-Dz
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:58:48 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xfeqa-0000yY-VC
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 09:58:48 -0500
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 45D701FD30;
 Mon, 21 Dec 2026 14:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797865123; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=8YnDfV01Z6cryHqailw0MqEnm1bcL0GdJELWEpSdbp4=;
 b=FBmd6TxTuif944gg5ZofdhBqqJqYoWx7j8H93ubVUZkDz9cX+L0Nksrv0K3GkQagIor8DN
 qpJVRvvw6182Dzl2HZzUd71hx2+yZ9ZLrLgBa2/TFLRwrJWygdC2DDLNa+XcqESiu4Aggu
 VgUc6JY7UX8owZexeBKI8xrcO3kR9O0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797865123;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=8YnDfV01Z6cryHqailw0MqEnm1bcL0GdJELWEpSdbp4=;
 b=+0XbUfkTkZMvw5YvVLWgTpNMwdW9lRPCT46+e/l6LNnMOeF41+8eoEs5py/2cWvU10OHeg
 sYAv1TpYb8xAXfAA==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=By2vLmwH;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=+YCY6goC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797865122; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=8YnDfV01Z6cryHqailw0MqEnm1bcL0GdJELWEpSdbp4=;
 b=By2vLmwHRJuEJ+LeqHu14o6RZqgbR+22BiZVqvRRybHKn+vTqS0j8HgDcIKxcGBI1JJsgZ
 brZpYKR2O8NDA9/pTuauGl4fCa14GtSpuiPFPmlKkrA09nPUtGyVCuTyLmb1a4EHF8wNwe
 f9jZskjefhRMgiupHo863ZoKfBN2H/Q=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797865122;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=8YnDfV01Z6cryHqailw0MqEnm1bcL0GdJELWEpSdbp4=;
 b=+YCY6goCdWYYjtlCmyx+4lCsOsdzyini2WpRIAX5GIlyFH0GlK1ZQcMoDHLSDchL4nbvQR
 OTWsu5y0fBQmTCDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C08531339F;
 Mon, 21 Dec 2026 14:58:41 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id AKNtFqE+KWv7LgAAD6G6ig
 (envelope-from <farosas@suse.de>); Mon, 21 Dec 2026 14:58:41 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Peter Xu <peterx@redhat.com>, John Snow <jsnow@redhat.com>
Subject: Re: [PULL 2/3] migration: Ensure VMStateField compound literals are
 const
In-Reply-To: <e40f34b6-5216-4421-801a-e7bfb4027281@oss.qualcomm.com>
References: <20261218211442.1328157-1-farosas@suse.de>
 <20261218211442.1328157-3-farosas@suse.de>
 <e40f34b6-5216-4421-801a-e7bfb4027281@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:58:34 -0300
Message-ID: <87ld5iptnp.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 45D701FD30
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.51 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; ARC_NA(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 MISSING_XM_UA(0.00)[]; TO_DN_SOME(0.00)[];
 MIME_TRACE(0.00)[0:+];
 SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim]; RCVD_TLS_ALL(0.00)[];
 RCPT_COUNT_THREE(0.00)[4]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; MID_RHS_MATCH_FROM(0.00)[];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[qualcomm.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,checkpatch.pl:url,suse.de:email,suse.de:dkim];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -13.51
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com> writes:

> On 18/12/26 22:14, Fabiano Rosas wrote:
>> From: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
>>=20
>> Since commit 03fee66fde3f ("vmstate: constify VMStateField")
>> VMStateDescription::fields takes a const VMStateField *, and
>> the API has expected const-qualified compound literals ever
>> since. Still various files declare non-const (VMStateField[])
>> literals, forcing the linker to place these tables in .data
>> instead of .rodata.
>>=20
>> Convert the remaining (VMStateField[]) compound literals to
>> (const VMStateField[]) so the arrays can live in read-only
>> sections.
>>=20
>> Teach checkpatch.pl to reject new non-const VMStateField[]
>> compound literals, so this stays fixed.
>>=20
>> Inspired-by: John Snow <jsnow@redhat.com>
>> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
>> Reviewed-by: Peter Xu <peterx@redhat.com>
>> Link: https://lore.kernel.org/qemu-devel/20261120172902.63398-1-philmd@o=
ss.qualcomm.com
>> [farosas: added missing cpr.c and vmstate.c instances]
>
> Uh, only 1 month passed and I don't recall this at all, but
> pretty sure it was tested. Maybe cpr.c and vmstate were updated
> meanwhile, requiring a rebase? Anyway thanks for fixing directly!
>

Yeah, no worries. But definitely a rebase situation, sorry if my wording
may imply your patch was incomplete, that was not my intention.

>> Signed-off-by: Fabiano Rosas <farosas@suse.de>
>> ---
>>   hw/acpi/generic_event_device.c |  2 +-
>>   hw/char/max78000_uart.c        |  2 +-
>>   hw/char/stm32l4x5_usart.c      |  2 +-
>>   hw/gpio/bcm2838_gpio.c         |  2 +-
>>   hw/gpio/pca9554.c              |  2 +-
>>   hw/gpio/pcf8574.c              |  2 +-
>>   hw/gpio/stm32l4x5_gpio.c       |  2 +-
>>   hw/i386/amd_iommu.c            |  4 ++--
>>   hw/i3c/dw-i3c.c                |  2 +-
>>   hw/intc/hex-l2vic.c            |  2 +-
>>   hw/misc/aspeed_ltpi.c          |  2 +-
>>   hw/misc/aspeed_pwm.c           |  2 +-
>>   hw/misc/bcm2838_rng200.c       |  2 +-
>>   hw/misc/riscv_cmgcr.c          |  2 +-
>>   hw/misc/riscv_cpc.c            |  2 +-
>>   hw/misc/stm32l4x5_exti.c       |  2 +-
>>   hw/misc/stm32l4x5_rcc.c        |  6 +++---
>>   hw/misc/stm32l4x5_syscfg.c     |  2 +-
>>   hw/net/i82596.c                |  2 +-
>>   hw/net/npcm_gmac.c             |  2 +-
>>   hw/net/npcm_pcs.c              |  2 +-
>>   hw/sensor/adc128d818.c         |  2 +-
>>   hw/uefi/var-service-core.c     |  2 +-
>>   hw/uefi/var-service-policy.c   |  2 +-
>>   hw/uefi/var-service-sysbus.c   |  2 +-
>>   hw/uefi/var-service-vars.c     |  6 +++---
>>   hw/vfio/cpr-iommufd.c          |  4 ++--
>>   hw/vfio/cpr-legacy.c           |  2 +-
>>   hw/vfio/cpr.c                  |  4 ++--
>>   migration/cpr.c                |  4 ++--
>>   migration/vmstate.c            |  2 +-
>>   scripts/checkpatch.pl          |  6 ++++++
>>   target/arm/machine.c           |  2 +-
>>   target/i386/machine.c          | 10 +++++-----
>>   target/ppc/machine.c           |  2 +-
>>   35 files changed, 52 insertions(+), 46 deletions(-)

