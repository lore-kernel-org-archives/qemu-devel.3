Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BB5606A321
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=BfGRw8wr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0iCRB364;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=0t6gKPxD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=SCA3mlCp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdUUh-0005Hw-U9; Tue, 15 Dec 2026 10:31:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>)
 id 1xdUUU-0005ER-F6; Tue, 15 Dec 2026 10:31:00 -0500
Received: from smtp-out1.suse.de ([2a07:de40:b251:101:10:150:64:1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>)
 id 1xdUUS-0007y9-6J; Tue, 15 Dec 2026 10:30:57 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id E891E22265;
 Tue, 15 Dec 2026 15:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797348653; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PcZDgXDIyl+DPYSiqlC3n2bSlhIfdWNXwgap0bTTsIc=;
 b=BfGRw8wrKrjb+/iPHdbE1K7Jy1NDmJHftGp9hXC5amummhfdOk3A4qki1CIfsVJM9ff6qx
 OoYqs9gEE/+SrIT9n769nfvFEjqRUMhDPjr+tNtKR8ps3inNyt/p8YiZEvOj7Thy8WBIf6
 Nh/hUfcetyhFBi4G/7H/L2JpJlaU37E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797348653;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PcZDgXDIyl+DPYSiqlC3n2bSlhIfdWNXwgap0bTTsIc=;
 b=0iCRB364rrt+CHzzBk9cxkYE88LBMGwm6NpiPdfxHk23c4s6VotLFt77+Ppa9hrVgwQwVM
 ipt3m7ylbbvyceAw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797348651; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PcZDgXDIyl+DPYSiqlC3n2bSlhIfdWNXwgap0bTTsIc=;
 b=0t6gKPxD9EAQZpSDnioU8duhaFcJTjRPoH+2c+D+44LA7jZkKS7RopaAeJ1LYf7nTIFsR9
 teOeLn4srr1map2xBPZpkD8LTOHT3DGrJ/vDslEztMXDaup7KYCufj5tkj6ywy6EoxSIig
 JqUctG0xwWK4bWVxGF0kTKIpSyIgpaM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797348651;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PcZDgXDIyl+DPYSiqlC3n2bSlhIfdWNXwgap0bTTsIc=;
 b=SCA3mlCpvFc1o9rnabzwM2eOkYQkzjELnSZGWJrJvGZmBRRNDcqU+tDr7vl6Uv1LtiJp+j
 RF8FT7iq6pT6QeCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 412F91344F;
 Tue, 15 Dec 2026 15:30:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 8mrjMipdIWujHgAAD6G6ig
 (envelope-from <farosas@suse.de>); Tue, 15 Dec 2026 15:30:51 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Alexander Mikhalitsyn <alex@amutable.com>, qemu-devel@nongnu.org
Cc: =?utf-8?Q?St=C3=A9phane?= Graber <stgraber@stgraber.org>, Jesper Devantier
 <foss@defmacro.it>, qemu-block@nongnu.org, Zhao Liu <zhao1.liu@intel.com>,
 Peter Xu <peterx@redhat.com>, Keith Busch <kbusch@kernel.org>, Klaus
 Jensen <its@irrelevant.dk>, Alex =?utf-8?Q?Benn=C3=A9e?=
 <alex.bennee@linaro.org>, Paolo
 Bonzini <pbonzini@redhat.com>, Alexander Mikhalitsyn <alex@amutable.com>
Subject: Re: [PATCH v2] tests/functional/x86_64: fix race in NVMe live
 migration test
In-Reply-To: <20261203095327.31399-1-alex@amutable.com>
References: <20261203095327.31399-1-alex@amutable.com>
Date: Tue, 15 Dec 2026 12:30:48 -0300
Message-ID: <87a4m6blxz.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; SUSPICIOUS_RECIPS(1.50)[];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 RCPT_COUNT_TWELVE(0.00)[12]; RCVD_VIA_SMTP_AUTH(0.00)[];
 ARC_NA(0.00)[]; MISSING_XM_UA(0.00)[]; MIME_TRACE(0.00)[0:+];
 RCVD_TLS_ALL(0.00)[]; TO_DN_SOME(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; FROM_HAS_DN(0.00)[];
 MID_RHS_MATCH_FROM(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[amutable.com:email,
 test_nvme_mig_workload.pid:url, linaro.org:email,
 imap1.dmz-prg2.suse.org:helo]
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:1;
 envelope-from=farosas@suse.de; helo=smtp-out1.suse.de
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

Alexander Mikhalitsyn <alex@amutable.com> writes:

> This test uses /tmp to hold test_nvme_mig_workload.pid file, which
> is a PID of a "workload" process (producing heavy read I/O).
>
> Earlier I did a mistake and forgot to mount /tmp as tmpfs, instead
> /tmp was using the same storage as root-filesystem (which lives on
> NVMe device).
>
> The problem here is that for this device we use "snapshot=3Don" mode,
> so after live migration all data that was written on the underlying
> disk is lost. It is not critical for the test itself (because it's
> read-only test by design), but very critical for the test logic
> that uses /tmp to find out the PID of the workload process to kill it
> after live migration. Absence of this file causes test to fail
> spontaneously.
>
> Another part of the fix to make test more stable is to set migration
> parameters downtime-limit and max-bandwith explicitly. As Alex
> and Peter has reported only with this change test becomes stable enough.
> [ I personally wasn't able to reproduce the problem on my 2 different
> amd64 machines. ]
>
> Link: https://lore.kernel.org/all/20260921190345.1709227-1-alex.bennee@li=
naro.org/
> Reported-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> Tested-by: Peter Xu <peterx@redhat.com>
> Tested-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
> ---
>  tests/functional/x86_64/test_nvme_migration.py | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/tests/functional/x86_64/test_nvme_migration.py b/tests/funct=
ional/x86_64/test_nvme_migration.py
> index 890f0aab6d..a82551309a 100755
> --- a/tests/functional/x86_64/test_nvme_migration.py
> +++ b/tests/functional/x86_64/test_nvme_migration.py
> @@ -75,6 +75,11 @@ def configure_machine(self, vm):
>      def launch_source_vm(self, vm):
>          vm.launch()
>=20=20
> +        vm.cmd('migrate-set-parameters', **{
> +            'downtime-limit': 2000000,
> +            'max-bandwidth': 10 * 1024**3,
> +        })
> +
>          self.wait_for_console_pattern('Entering emergency mode.', vm)
>          prompt =3D '# '
>          self.wait_for_console_pattern(prompt, vm)
> @@ -94,6 +99,8 @@ def launch_source_vm(self, vm):
>                                            prompt, vm=3Dvm)
>          exec_command_and_wait_for_pattern(self, 'mount -t sysfs sysfs /s=
ys',
>                                            prompt, vm=3Dvm)
> +        exec_command_and_wait_for_pattern(self, 'mount -t tmpfs tmpfs /t=
mp',
> +                                          prompt, vm=3Dvm)
>=20=20
>          # Run workload before migration to check if it continues
>          # to run properly after migration.

Queued, thanks.

