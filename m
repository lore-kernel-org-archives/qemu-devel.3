Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4797D606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ESIuha1k;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1Qxnr0Mn;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2H8rGT+P;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=1DWarHK8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeKJq-0000O3-57; Thu, 17 Dec 2026 17:51:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeIoh-0003DJ-ET
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:15:22 -0500
Received: from smtp-out2.suse.de ([195.135.223.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <farosas@suse.de>) id 1xeIoc-00041i-TP
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 16:15:10 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 3AA422035E;
 Thu, 17 Dec 2026 21:15:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797542104; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=aXLyL6Fk0dHE5soiuW5jdaKqfaVT8xKd/MrFOEl6OXI=;
 b=ESIuha1ksSvOc2VJG1AIFOxeTCa1gHzncxqlUFTaBtFwq2R0GNaXcckfALufyR7b2Mt4yB
 ysEyqlpPkeSWpDRxERPBstE+z0qwOxk3Wzn7YVvwrsaAPueJslmZ12nci9cA9LWbT/k0E3
 LejVlheawkdmA3QJauINWjGFHwhSyoM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797542104;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=aXLyL6Fk0dHE5soiuW5jdaKqfaVT8xKd/MrFOEl6OXI=;
 b=1Qxnr0MnKB+kl81Yw7fK8A/BWAiqCtrT8zWjYTBO+r0rk6JLxulYoBxqoSMDm7gIIdgFmI
 1bTdJ9KdDcoalUDA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797542103; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=aXLyL6Fk0dHE5soiuW5jdaKqfaVT8xKd/MrFOEl6OXI=;
 b=2H8rGT+POWRj5PFtUSyn4acfqMNrI7sOjHY8wBrolkpPGQYmMWiU5AGx56lctvnMK+EQ3l
 Jr67WNIqThmGowqVUGj+mbaKsTG5Aj8dsb35dNr7a+RM1JxXGw3VfK0VgcEZ1CFYmhvNgG
 EvsAgS8x9b/HLFiVzh+Jy1NjupihHwA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797542103;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=aXLyL6Fk0dHE5soiuW5jdaKqfaVT8xKd/MrFOEl6OXI=;
 b=1DWarHK8MBPvfltnrjKz4JmHQNKDz1pcRuxLAAbfsFb9Ld+UY+cX9/Bic6irQiFj5L1ovs
 jxBtEpJkFIQAhiCg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B74C31348F;
 Thu, 17 Dec 2026 21:15:02 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id K8MpFNZQJGtHKQAAD6G6ig
 (envelope-from <farosas@suse.de>); Thu, 17 Dec 2026 21:15:02 +0000
From: Fabiano Rosas <farosas@suse.de>
To: Peter Xu <peterx@redhat.com>, qemu-devel@nongnu.org
Cc: Jiri Denemark <jdenemar@redhat.com>, Serge Hallyn <sergeh@kernel.org>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com, Vladimir
 Sementsov-Ogievskiy <vsementsov@yandex-team.ru>, =?utf-8?Q?Daniel_P_=2E?=
 =?utf-8?Q?_Berrang=C3=A9?=
 <berrange@redhat.com>, Haresh Khandelwal <hakhande@redhat.com>
Subject: Re: [PATCH RFC 00/21] migration: Handshake feature
In-Reply-To: <20261207191644.1521268-1-peterx@redhat.com>
References: <20261207191644.1521268-1-peterx@redhat.com>
Date: Thu, 17 Dec 2026 18:15:00 -0300
Message-ID: <87fqvvvcbv.fsf@suse.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Spam-Score: -13.30
X-Spamd-Result: default: False [-13.30 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[];
 RCVD_TLS_ALL(0.00)[]; MIME_TRACE(0.00)[0:+];
 MISSING_XM_UA(0.00)[]; RCPT_COUNT_SEVEN(0.00)[9];
 MID_RHS_MATCH_FROM(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FROM_HAS_DN(0.00)[]; TO_DN_SOME(0.00)[];
 FROM_EQ_ENVFROM(0.00)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2];
 DBL_BLOCKED_OPENRESOLVER(0.00)[gitlab.com:url,imap1.dmz-prg2.suse.org:helo]
Received-SPF: pass client-ip=195.135.223.131; envelope-from=farosas@suse.de;
 helo=smtp-out2.suse.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Peter Xu <peterx@redhat.com> writes:

> CI: https://gitlab.com/peterx/qemu/-/pipelines/3164522321
>
> This is my first attempt to introduce the handshake feature, slightly
> bigger than I thought, so let me still tag it RFCv1.
>

I have some comments on the general direction that don't quite fit in a
single patch, I'll try to summarize them here, even if I may have
already mentioned something.

> In case unclear, this is definitely not for 11.2..
>
> One quick mention is, I have already fed this to LLM for a full round of
> review, and I should have addressed most of the issues I think matter.  I
> actually wonder if Rust is as helpful now when with AI review covering
> likely all possible memory leaks..  Well, another question, let's leave it
> for later.
>
> Background
> ==========
>
> QEMU migration used to be almost single-way traffic: the source runs in a
> loop dumping device states, destination QEMU receives things and apply.
>
> There're return path enabled when selected (should be almost always happen
> in modern Libvirt), however it doesn't really happen much except some
> trivial messages like MIG_CMD_PING, or MIG_CMD_OPEN_RETURN_PATH... which
> seems to be not very helpful, yet.
>
> The last message was important, though, called MIG_RP_MSG_SHUT, which dest
> QEMU sends back to safely close off the migration stream and acknowledge
> the switchover transition.  But that's all about it.
>
> What is migration handshake?
> ============================
>
> Migration handshake is a new phase added into the beginning of the QEMU
> live migration routine, so that both sides of QEMUs can have a talk over
> things before the migration process really kicks off.
>
> It will also be part of the old SETUP state on both sides.  It means no new
> migration states are added, however there will be something more done
> during the SETUP phase now comparing to before this series.
>
> To properly define this process, it has quite a few attributes that are
> different from the generic migration routine:
>
> - Not performance critical
>
>   At least yet, by design. I assumed it makes sense to not worry about fast
>   or slow this process happens, because during SETUP nothing is really sent
>   (esepcially, RAM), so it should have zero impact on the performance of
>   migration later on.
>
> - Bi-directional
>
>   It should be a conversation, not a single-direction dump anymore.  It
>   should happen on the main thread before anything else starts happening.
>
>   During this process, the source and destination QEMUs can talk to each
>   other freely, following some protocol we define, exchanging information
>   either for context setup (similar to vmstate handler SETUP, in terms of
>   what save_setup() hook does, but now there will be round-trips), or help
>   decide / figure out what could happen later in the real migration
>   process.
>
>   For this, QEMUFile isn't proper anymore because it's single-directioned,
>   we need to operate on iochannels.
>
> - Flexible
>
>   It should be extremely flexible, so it should be trivial to exchange any
>   form of data.  OTOH, the current migration stream is actually not as
>   flexible: the VMSD is still flexible, but the rest are almost binary
>   dumps and they're dead rules we need to follow.
>
> - Easy to maintain compatibility
>
>   Here, it is not about being compatible with old binaries without
>   handshake, but it's about easy to keep compatibility with binaries with
>   an _older_ handshake after we merge a first version.
>
>   One goal of the procotol design is, it should be easy to either add new
>   sub-features into it, or even change the whole protocol.
>
>   The former (add new elements) are almost certain to happen, the latter
>   (completely change of protocol) should be doable but not planned.  The
>   hope is after proper review we make the latter less likely to happen by
>   making it right since the start.  It's like QEMU_VM_FILE_VERSION now is 3
>   and at least I was not around when it was 1 or 2 and it hasn't changed
>   for a very long time.
>
> Problems
> ========
>
> We shouldn't introduce new code with no good reason.  I'll list a few
> problems that may further be built on top of a basic handshake feature
> described above.
>
> We may or may not fix all the problems ultimately, but handshake should be
> a dependency if we do.  Also, this also may not be the complete list of
> things handshake can do, but just to start brainstorming such.
>
> Channel Establishment
> ---------------------
>
> This used to be chaos, and one major reason why I worked on this: I want to
> get rid of this code after 6 years.
>
> I was part to blame when I was working on the postcopy preempt feature,
> which was concurrently happening with Juan's work on multifd. None of us
> noticed migration introduced quite a few types of channels on its own, and
> none noticed the importance of managing the channels properly.
>
> At that time, it was hard to notice, because nobody planned to enable
> multifd and postcopy together at all yet.  However, now when we start to
> allow people enable both.  Even with current master branch, when a postcopy
> got interrupted with multifd=on, we will not re-initiate the multifd
> channels, ignoring them completely.  It was working only by accident that
> when we check "if main and multifd channels are all setup" we took the dead
> multifd channels into account, and it's also an accident we can clean up
> the multifd channels after postcopy finally completed.
>
> Even before that, we have channel race conditions even between the main
> channel and e.g. multifd channels.  One can refer to Manish's work in
> 6720c2b3272.
>
> With handshake, we can synchronously create each type of channel, then
> since the handshake happens on the main thread, the main thread cannot race
> with anything else either.
>
> This sub-feature is already implemented in this series, and it is the only
> sub-feature implemented so far.
>
> Sync capabilities / parameters
> ------------------------------
>
> Migration requires both sides of QEMUs to setup exactly the same migration
> parameters and capabilities.  If some of them not set right, then things
> can explode in weird ways.
>
> That is the kind of thing that when we do with Libvirt we don't need to
> worry at all, but whenever we do migration with QEMU it feels slightly odd.
>
> Ideally, we can synchronize all these in the handshake routine.
>
> This series didn't yet do it, even if it seems cheap and trivial.  One
> reason is I haven't settled how to do it for all capabilities / parameters,
>
> One being the handshake parameter itself, which is less of a concern,
> because we can enable handshake on new machine types unconditionally, then
> people can forget this parameter forever (old machines types should not use
> it at all).
>

But that's not what this series does, right?

This is something I'd like you to clarify. Can't we move the handshake
earlier? Take the main URL and start an extra connection there for the
handshake, do all the talk, close that channel and then proceed with the
channel-sync? I don't like how this series needs so many prereq. patches
when in theory the handshake should be just one thing added at the very
start of migration.

TLS aside, of course.

> The other one is TLS where it is used even before handshake happens: if we
> say the handshake should happen on a TLS encrypted channel, then we may
> need to have a whitelist not syncing because TLS will need to be specified
> correctly on both sides (even if we can sync most of the rest).
>
> CoCo SETUP phase
> ----------------
>
> CoCo setup phase may require multiple handshakes between the source and
> destination VM instances, please refer to Artem's document here:
>

Let's begin converging on the terms, what about using "handshake" for
the "ability to exchange messages before migration starts". It starts
when src decides and ends when everything is configured and both sides
are ready to start the actual migration. Or does the COCO use-case
actually requires a second handshake_init?

> https://lore.kernel.org/r/f4f34bc3dd22c0e47b5ee764b1a4db8940cbbbec.camel@gmail.com
> https://github.com/dedekind/dedekind-share/blob/master/2026/tdx-live-migration.md#setup-session-1
>
> Guest ABI verification
> ----------------------
>
> Currently, if we try to migrate a source QEMU to a destination QEMU but
> some of the guest ABI doesn't match, the migration will normally happily
> start, until converge happen and all data dumped to destination, seeing an
> error somewhere and boom migration failed.
>
> It could happen in many forms.
>
> When source somehow contains some extra devices that dest doesn't have,
> then dest may fail at end stage finding some extra device state nowhere to
> apply.
>
> When it's the dest having extra devices, it could try to load those device
> states finding that the incoming stream isn't the device state it wants.
>
> Or what is more commonly happening is, both sides have exactly the same
> device setup and QEMU cmdlines, but then maybe the dest host had an older
> kernel that miss some feature the VM needs, so it can only detects it after
> trying to enable it, again, only at the very last stage of migration.
>
> We could do better if with a handshake mechanism: we can try to figure it
> out during the handshake.  The worst case is we can dump all device states
> in advance while VM stopped for a short while, but that's still tricky to
> be done right if the post_load() on dest QEMU may access guest memory,
> which is common.  We need to work it out, but all these if ever working
> will rely on something like handshake to start with.
>
> Design
> ======
>
> Main channel isolation
> ----------------------
>
> The first thing this series does (roughly what the initial 15 patches do)
> is to paving way for a handshake to happen either in the migration thread
> (source QEMU) or the loadvm coroutine (dest QEMU).

I find this super backwards. The migration thread and the coroutine are
the very well-established bounds of the migration execution. The
handshake was supposed to be something that happens before that and only
for a brief moment. IOW, if the thread and the coroutine are live, the
migration is also live.

Adding a preliminary step that talks over the network and has its own
requirements is sooner or later going to require changes that affect the
thread/coroutine in ways that break the subtle relationships they have
with other parts of the code.

The handshake should happen either on the main threads or on its own
dedicated thread. It does what it needs and exits. Then the migration
begins as usual.

> It's still a shame that we haven't landed threadify loadvm work or I
> don't need to make some code work for both, but it's still not a lot
> of code, so it's less of a concern, almost about a `QemuEvent'
> variance that works for both cases (`MigEvent').
>

Actually the coroutine model seems to fit the handshake concept better,
no? Because it can keep yielding at every step.

> The isolation work is to postpone QEMUFile creation and setup until after
> one point, so that it'll be easy for me to start injecting the handshake
> logic to be before it but after the main channel is ready (in form of
> QIOChannel, not QEMUFile).
>
> Handshake core
> --------------
>
> Due to the attributes I listed for a handshake process, this proposal is
> based on a full JSON scheme to do handshake.  It means, source and dest
> QEMUs will talk in JSON blobs.  It might be slow, which hopefully isn't a
> major issue.  OTOH, it's extremely flexible and extensible.
>
> And it definitely looks very like QMP, but a simpler version.  We have the
> json parser already around to use, reliable and well tested.

stupid idea: Could we start a QMP monitor that has one end on src and
another on dst and make the handshake be just a series of QMP commands?

> Those are major reasons I didn't go further to explore something like
> Protobuf from discussion with Fabiano offlist, but still happy to
> change if there're good reasons I didn't find.
>
> I still introduced a very small header to make recv() of JSON easier (to
> include a length, also this actually trivially work for binary blob too,
> but maybe not necessarily needed).  Message Format:
>
>   +------------+--------------+------------------------------+
>   | MAGIC (4B) | MSG_LEN (4B) |       Message Body (JSON)    |
>   +------------+--------------+------------------------------+
>
> I introduced another 32bit magic for it ("XMIG", represents "eXchange
> MIGration") dumped into the main channel to say handshake enabled.
> Following it, there will be a trivial version handshake and that's it.
>
> For each JSON, it can be anything in form of (TYPE required, CONTENTS
> optional):
>
>   {"type": TYPE, "*contents": { CONTENTS } }
>
> Currently it looks like this:
>
>   # Source sends its handshake version
>   Send: { "type": "handshake-init", "contents": { "version": v_src } }
>
>   # Dest sends back its handshake version
>   Recv: { "type": "handshake-init", "contents": { "version": v_dst } }
>
>   # Source sends the final version to use
>   Send: { "type": "handshake-init", "contents": { "version": v_final } }
>
>   # Dest acknowledge
>   Recv: { "type": "ok" }
>
> Note that even if it's a conversation, it's still the source QEMU that is
> driving the talk.
>

It's definitely weird to see some _recv on the src side.

> All of it is implemented in patch "migration/handshake: core".
>
> Handshake v1 protocol
> ---------------------
>
> Based on the simple scheme defined, I further defined the v1 of the
> handshake protocol.
>
> The idea is we can have a list of sub-features to use, both sides of QEMU
> will synchronize on the list of features to enable first, then walk over
> all the features.  It looks like this:
>
>   # Source sends its own list of features
>   Send: { "type": "features-list",
>           "contents": { "features": [ "feat1", "feat2", "feat3", ... ] } }
>
>   # Dest responds with its preferred list of features
>   Recv: { "type": "features-list",
>           "contents": { "features": [ "feat1", "feat2", "feat4", ... ] } }
>
>     (note: normally dest may not send feat4 at all if it notices src
>      missing it.. but trying to give an example to demostrate the subset
>      calculation below..)
>
>   # Source sends final list of features to use
>   Send: { "type": "features-list",
>           "contents": { "features": [ "feat1", "feat2" ] } }
>
>   # Dest ack
>   Recv: { "type": "ok" }
>
>   (for each feature... do below...)
>
>   # Source starts handshake feature "feat1"
>   Send: { "type": "feature-start", "contents": { "name": "feat1" } }
>
>   # Dest ack
>   Recv: { "type": "ok" }
>
>   # (feature protocol happens... offered in feature handlers)
>
>   # Source ends the handshake process of "feat1"
>   Send: { "type": "feature-end", "contents": { "name": "feat1" } }
>
>   # Dest ack
>   Recv: { "type": "ok" }
>
>   (after running all features...)
>
>   # Source says, handshake all complete
>   Send: { "type": "handshake-complete" }
>
>   # Dest ack
>   Recv: { "type": "ok" }
>
> The patch "migration/handshake: Introduce v1 protocol" implemented this v1
> protocol, with no sub-feature introduced.
>
> Then, right after that patch, it's the patch that introduced the first and
> only sub-feature this series introduced, which is the "channel-sync"
> sub-feature.
>
> For each of the patch, there're rich commit logs to read, hopefully
> addressing anything that worth mentioning.  If not, please shoot.
>
> Comments welcomed, thanks.
>
> Peter Xu (21):
>   migration: Introduce migration_outgoing_resume()
>   migration: Split migration_start_outgoing() logic into two parts
>   migration/postcopy: Convert postcopy_do_resume() to take errp
>   migration/postcopy: Move resume path main channel setup to thread
>   migration/postcopy: Postpone dest resume path main channel process
>   migration/postcopy: postcopy_pause_incoming() works without rp
>   migration: Introduce migration_state_fail_unless_cancelling()
>   migration: Provide a fail label for failure with Error
>   migration/bg-snapshot: Make fail path allow SETUP phase
>   migration/multifd: Refactor multifd_send_setup() failure path
>   migration/multifd: Add tracepoints for setup and state cleanup
>   migration/postcopy: Introduce postcopy_preempt_channel_wait()
>   migration: Delay qemufiles and return path into migration thread
>   migration: Introduce migration_channel_process_incoming_one()
>   migration: Allow incoming failure path to work for SETUP phase
>   migration: Add "handshake" migration parameter
>   migration/handshake: core
>   migration/handshake: Introduce v1 protocol
>   migration/handshake: Introduce sub-feature "channel-sync"
>   tests/migration-test: Rename the double-failure postcopy test
>   tests/migration-test: Handshake test cases
>
>  qapi/migration.json                    |    8 +
>  migration/handshake.h                  |   69 ++
>  migration/migration.h                  |   14 +
>  migration/multifd.h                    |    2 +-
>  migration/options.h                    |    1 +
>  migration/postcopy-ram.h               |    1 +
>  migration/channel.c                    |  119 ++-
>  migration/handshake.c                  | 1236 ++++++++++++++++++++++++
>  migration/migration-hmp-cmds.c         |    4 +
>  migration/migration.c                  |  279 ++++--
>  migration/multifd.c                    |   50 +-
>  migration/options.c                    |   10 +
>  migration/postcopy-ram.c               |   18 +-
>  migration/savevm.c                     |   37 +-
>  migration/socket.c                     |   10 +
>  tests/qtest/migration/postcopy-tests.c |   33 +-
>  tests/qtest/migration/precopy-tests.c  |   24 +
>  tests/qtest/migration/tls-tests.c      |   38 +
>  migration/meson.build                  |    1 +
>  migration/trace-events                 |    9 +
>  20 files changed, 1782 insertions(+), 181 deletions(-)
>  create mode 100644 migration/handshake.h
>  create mode 100644 migration/handshake.c

