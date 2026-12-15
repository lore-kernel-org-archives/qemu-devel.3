Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EF5606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=N30VyYOr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BUo1UpMP;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=N30VyYOr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BUo1UpMP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdU22-0003M8-Ah; Tue, 15 Dec 2026 10:01:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>)
 id 1xdU1z-0003Kf-LD; Tue, 15 Dec 2026 10:01:31 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>)
 id 1xdU1y-0008Iy-2o; Tue, 15 Dec 2026 10:01:31 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 716A81F896;
 Tue, 15 Dec 2026 15:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797346885; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1HtGOclR0uNjbJYJ4lkjIQAbpgZOOie+IxtsDsIJoSg=;
 b=N30VyYOrn2h4TSTnXWQn1eFkplJC+TPWmlbf406PdQgILBHI7PEiyxsu4c7oY6YMCrKibT
 OX6dYAIC6Osr+aaoriKuiZmQAk86SEfRuCA8l8CrtR9X8qoo8FpR1ydH61alSGmVLAtMu0
 okUeWotbuABCj6V2VR4ktge1r2ClAB4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797346885;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1HtGOclR0uNjbJYJ4lkjIQAbpgZOOie+IxtsDsIJoSg=;
 b=BUo1UpMPCkQgsUXm//OWH9Mw1b+TpffOFIoSivXAd8QqXSiIVI9CDtHmzg6bAutTfMTh6h
 7/+jj+uJqZ8lOJAg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797346885; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1HtGOclR0uNjbJYJ4lkjIQAbpgZOOie+IxtsDsIJoSg=;
 b=N30VyYOrn2h4TSTnXWQn1eFkplJC+TPWmlbf406PdQgILBHI7PEiyxsu4c7oY6YMCrKibT
 OX6dYAIC6Osr+aaoriKuiZmQAk86SEfRuCA8l8CrtR9X8qoo8FpR1ydH61alSGmVLAtMu0
 okUeWotbuABCj6V2VR4ktge1r2ClAB4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797346885;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1HtGOclR0uNjbJYJ4lkjIQAbpgZOOie+IxtsDsIJoSg=;
 b=BUo1UpMPCkQgsUXm//OWH9Mw1b+TpffOFIoSivXAd8QqXSiIVI9CDtHmzg6bAutTfMTh6h
 7/+jj+uJqZ8lOJAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id ECAE713408;
 Tue, 15 Dec 2026 15:01:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id HvA0IURWIWuSfwAAD6G6ig
 (envelope-from <farosas@suse.de>); Tue, 15 Dec 2026 15:01:24 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Peter Xu <peterx@redhat.com>, Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, =?utf-8?Q?Marc-Andr=C3=A9?= Lureau
 <marcandre.lureau@redhat.com>, qemu-ppc@nongnu.org, qemu-arm@nongnu.org
Subject: Re: [PATCH] migration: Ensure VMStateField compound literals are const
In-Reply-To: <ayBcxXxBxrZv2mF2@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261120172902.63398-1-philmd@oss.qualcomm.com>
 <ayBcxXxBxrZv2mF2@zhexu-thinkpadt14gen5.rmtcaon.csb>
Date: Tue, 15 Dec 2026 12:01:14 -0300
Message-ID: <87cxr2bnb9.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Spamd-Result: default: False [-13.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[]; MISSING_XM_UA(0.00)[];
 RCVD_VIA_SMTP_AUTH(0.00)[]; TO_DN_SOME(0.00)[];
 RCVD_TLS_ALL(0.00)[]; MID_RHS_MATCH_FROM(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FROM_HAS_DN(0.00)[]; RCPT_COUNT_FIVE(0.00)[6];
 FROM_EQ_ENVFROM(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2];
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Peter Xu <peterx@redhat.com> writes:

> On Fri, Nov 20, 2026 at 06:29:02PM +0100, Philippe Mathieu-Daud=C3=A9 wro=
te:
>> diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
>> index e7514a4a9f51..d7503357c861 100755
>> --- a/scripts/checkpatch.pl
>> +++ b/scripts/checkpatch.pl
>> @@ -3409,6 +3409,12 @@ sub process {
>>  				$herecurr);
>>  		}
>
> Just noticed this doesn't apply anymore, needs a repost.
>

I can fix it on the migration branch.

>>=20=20
>> +# check for non-const VMStateField[] compound literals in .fields initi=
alizers
>> +		if ($line =3D~ /\bfields\s*=3D\s*\((?!const\b)VMStateField\[\]\)/) {
>
>                                                ^
>                                                could add \s*?
>
>> +			ERROR("VMStateField[] compound literal should be const\n" .
>> +				$herecurr);
>> +		}
>> +
>>  # format strings checks
>>  		my $string;
>>  		while ($line =3D~ /(?:^|")([X\t]*)(?:"|$)/g) {
>> --=20
>> 2.55.0
>>=20

