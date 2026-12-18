Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49387606A336
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tXisvdZJ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jB1r6sY9;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tXisvdZJ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jB1r6sY9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeYCx-0000Ev-7N; Fri, 18 Dec 2026 08:41:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeYCv-0000EH-B0
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:41:13 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeYCs-0003a6-92
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 08:41:12 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 5A5FC1F7D5;
 Fri, 18 Dec 2026 13:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797601267; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=kkZXwplWnYGm4pLIrx0uLiVNicXS4/zCPQBneLhxoBk=;
 b=tXisvdZJLStIxNXhlv7u3WcnWixRb62DGdcrf9B7+Cku6502d9OW9IrWVCRXFTuk8R8SoE
 dRGTh/uODbXacKx5bthw/F8Qq7g/30zhlepHkgEG9u+/ui+9jpWP6F1hoZ4RqZ5O/YGvPn
 7SbeQbyIkBzZY5WQ4YhsBNKQe5LEV4U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797601267;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=kkZXwplWnYGm4pLIrx0uLiVNicXS4/zCPQBneLhxoBk=;
 b=jB1r6sY94djiBdEZgmZEvdkiOk2nu54aGeo6Y/iokKhyfVoX7Lh2jjgo3XGvKLmPuY3ifY
 yfWbahAZlwo95sDw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797601267; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=kkZXwplWnYGm4pLIrx0uLiVNicXS4/zCPQBneLhxoBk=;
 b=tXisvdZJLStIxNXhlv7u3WcnWixRb62DGdcrf9B7+Cku6502d9OW9IrWVCRXFTuk8R8SoE
 dRGTh/uODbXacKx5bthw/F8Qq7g/30zhlepHkgEG9u+/ui+9jpWP6F1hoZ4RqZ5O/YGvPn
 7SbeQbyIkBzZY5WQ4YhsBNKQe5LEV4U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797601267;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=kkZXwplWnYGm4pLIrx0uLiVNicXS4/zCPQBneLhxoBk=;
 b=jB1r6sY94djiBdEZgmZEvdkiOk2nu54aGeo6Y/iokKhyfVoX7Lh2jjgo3XGvKLmPuY3ifY
 yfWbahAZlwo95sDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DB9AE1348F;
 Fri, 18 Dec 2026 13:41:06 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 1X7wHPI3JWtPTAAAD6G6ig
 (envelope-from <farosas@suse.de>); Fri, 18 Dec 2026 13:41:06 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Zixin Wang <w1355457260@gmail.com>, qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Amit Shah <amit@kernel.org>, Paolo
 Bonzini <pbonzini@redhat.com>
Subject: Re: [PATCH 0/2] tests/qtest: add functional virtio-serial coverage
In-Reply-To: <20261128125326.1087986-1-w1355457260@gmail.com>
References: <20261128125326.1087986-1-w1355457260@gmail.com>
Date: Fri, 18 Dec 2026 10:41:04 -0300
Message-ID: <875wwqvh8v.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Spamd-Result: default: False [-13.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 ARC_NA(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FREEMAIL_TO(0.00)[gmail.com,nongnu.org]; TO_DN_SOME(0.00)[];
 RCVD_TLS_ALL(0.00)[]; FREEMAIL_ENVRCPT(0.00)[gmail.com];
 MISSING_XM_UA(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; RCPT_COUNT_FIVE(0.00)[5];
 RCVD_COUNT_TWO(0.00)[2]; RCVD_VIA_SMTP_AUTH(0.00)[];
 MID_RHS_MATCH_FROM(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -13.30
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

Zixin Wang <w1355457260@gmail.com> writes:

> Add functional qtests for virtio-serial.  The first patch verifies the
> advertised features and the maximum number of ports in the config space.
> The second patch sends a small buffer through the port 0 transmit
> virtqueue and verifies that the host chardev receives it.
>
> The data path test exercises the non-multiport backward-compatible path.
> Multiport and control queue coverage is left for follow-up work.
>
> Testing:
> - built qemu-system-x86_64 and qos-test
> - ran the virtio-serial qtest group three consecutive times; all runs
>   passed 4/4:
>     QTEST_QEMU_BINARY=./build/qemu-system-x86_64 \
>         ./build/tests/qtest/qos-test -p \
>         /x86_64/pc/i440FX-pcihost/pci-bus-pc/pci-bus/virtio-serial-pci/virtio-serial/virtio-serial-tests
> - the group covers console-config, console-write, serialport-config
>   and hotplug
> - confirmed no temporary /tmp/qtest-virtio-serial-* files remain after
>   the test runs
>
> Signed-off-by: Zixin Wang <w1355457260@gmail.com>
>
> Zixin Wang (2):
>   tests/qtest/virtio-serial: check config space and features
>   tests/qtest/virtio-serial: exercise console data path
>
>  tests/qtest/virtio-serial-test.c | 115 +++++++++++++++++++++++++++++--
>  1 file changed, 108 insertions(+), 7 deletions(-)
>
>
> base-commit: 9751c62358073580cbf330a4df22077a7c6a407c

Queued, thanks!

