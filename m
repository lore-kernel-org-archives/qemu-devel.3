Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61043606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NOl5RV4N;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gbDenhP2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdoFC-0006gn-LC; Wed, 16 Dec 2026 07:36:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdoFB-0006fS-5q
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:36:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdoF9-00089u-9S
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 07:36:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797424583;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=7IbvmTPJOXf/3DCQaqn3Gtm7anQh1l1D4ztUHxIQKpk=;
 b=NOl5RV4NjYnMbbBiiipvZnbhOx3fOmxczpiEXISD8vWGRM64gebMQrBkkI6phEw13BBBYv
 DNi/gOJ4rQ+N0Mill81hnLbtLwqpAOdKZrnRqnECp7JAz8p6W/E5q/4ONs1vXIGKWrVKey
 zSFKNZx0aocCEB/Rn1D42UCgtiNGIbY=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-121-JQNzFHRVP56eHQq7As6HFw-1; Wed, 16 Dec 2026 12:36:21 +0000
X-MC-Unique: JQNzFHRVP56eHQq7As6HFw-1
X-Mimecast-MFC-AGG-ID: JQNzFHRVP56eHQq7As6HFw_1797424581
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-9243986c04bso9171496d6.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 04:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797424581; x=1798029381; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7IbvmTPJOXf/3DCQaqn3Gtm7anQh1l1D4ztUHxIQKpk=;
 b=gbDenhP29jRjAYyE45nH4wHuKSYL7p/EgPyBD833owyIZV9gh11sm7OSY4E18g/cXX
 pyongr5irO1rvsG4yCw8PWTKO/F0nf3QEEd9RjRvH2JSP76NLWt2szWHjHLY8+Y2+4G/
 E3JcXT7aCsvazl0SLqrmILf5ZkOzoP0ehHBpNwOqdM7KI0VzLQhqGJth1xbZWFGlzHgz
 gSEnC8sTZ+OymWdvYwutecSbOEmT38R667JSVoJThjbRkYRZOz9ZS8SpOtC54feeeINJ
 cC50HOQ89TKJGsBlIGMC/1O21Aiw+577PjkBnYx7jYfzcrAiZqBUnFGuYL9N4Gjwr5dw
 u6dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797424581; x=1798029381;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7IbvmTPJOXf/3DCQaqn3Gtm7anQh1l1D4ztUHxIQKpk=;
 b=vXseZSU/+wAnSTlxBEjdTcpolTwLnTw85mzwWBcRBa5AYr8N8IXGdx1GdzFuBcWsYm
 9tIVs2Kut1J++4QeicghlnIRpu2hGq0gqBK5uHIb+ZZGOVNX9GXkj/odEQO3/paIiX48
 MUBe6HD3FI2EC+oZuq/U9iqOAb4TMBs7olb/1LWGTqe2IS/PQfBs9/BSytYSSHhM0f54
 BLSDzGAdRVasZwzwnaKY6JLFw4RrQDT6uAhyhzgcCkYnrL2c783BHKaus1HTmzWhkp1n
 iOz003ObWzOaZxZnfayjOok888obwGSR4oK6MuLzqP8FUxfH6o23sWNibUMeZ9W4fZRv
 H4uQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE4EzuoWqvyNckhsmrtK+l9EDamNDLX1lgwkvUrm9Ut8TdcyucL6VnwZPnwznd8CKIRn1fhHyz9Tjvg@nongnu.org
X-Gm-Message-State: AB4q+uFzwYGgqCCjGg9zStpKMrPxyQH6mSuVcPjsOmt9vMa/UXh7hGuy
 HiHhYRZukpMGIR6jMX8Yg04Oa5n0g/6s+UHivpb040qHczlzpb9upupdEdIkSnxEvomNVNBnfeD
 bGJq53H1VdfHXp+65tMEoRNnmWV9ZbMiBB8XZX8YnQoE/FUpeObFLhmHB
X-Gm-Gg: AZFdTZcgKLdq41JGchX6iqyLSZfRKurzhft6H8DZtjN78JXqGBucHQowQyBgEX44Qk0
 asfIJQRKe6lsHuSX6rgeZjA5mCj/Cj7tCHip4fKRC/I+Aq+vacd+MB3lR+7xSVbPoppj4gmkHil
 CCQH0RzIa393LscSqNPV5dYC87fLDLX1Pu0sy2qWo59f47KmnND4a2CRw52ZDJNj+67NAPR/ksm
 ueNeJIuF8hMA8kE411PkjKWsc/FyzC4TNjJbyv/IoqJZxAKQ/GzXq4b2o/vs6pA/IJck0zF+RaO
 sRegdpWzLS56lOc7LSEySb0vv1T+hM1+10t41o/wQfdWweaAEWL7aUOhKfclQE7tz6oWTpcY8P3
 pib1+s6S+OWWWP2gVFroCHroAEb+4TpVtTsk+w/8K7IQga7FjIBkZgSg=
X-Received: by 2002:a05:620a:31a8:b0:94c:96cb:96cd with SMTP id
 af79cd13be357-94d8415def5mr289262785a.33.1797424580720; 
 Wed, 16 Dec 2026 04:36:20 -0800 (PST)
X-Received: by 2002:a05:620a:31a8:b0:94c:96cb:96cd with SMTP id
 af79cd13be357-94d8415def5mr289257285a.33.1797424580192; 
 Wed, 16 Dec 2026 04:36:20 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3aa7f91dsm171218685a.2.2026.12.16.04.36.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 04:36:19 -0800 (PST)
Date: Wed, 16 Dec 2026 07:36:18 -0500
From: Peter Xu <peterx@redhat.com>
To: Eric Blake <eblake@redhat.com>
Cc: "Denis V. Lunev" <den@openvz.org>, qemu-devel@nongnu.org,
 Fabiano Rosas <farosas@suse.de>, Juraj Marcin <jmarcin@redhat.com>
Subject: Re: [PATCH v2 2/5] migration/postcopy: set destination
 postcopy-active in the run BH
Message-ID: <ayKFwlfzGyTnYW5S@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261110183257.2930908-1-den@openvz.org>
 <20261110183257.2930908-3-den@openvz.org>
 <avSYgKj47LSRKOm8@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <avSYgKj47LSRKOm8@redhat.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 11, 2026 at 10:34:27AM -0600, Eric Blake wrote:
> On Tue, Nov 10, 2026 at 07:32:54PM +0100, Denis V. Lunev wrote:
> > From: Denis V. Lunev <den@openvz.org>
> > 
> > Commit 7b842fe354c ("migration: Introduce POSTCOPY_DEVICE state") made
> > the destination enter POSTCOPY_ACTIVE in loadvm_postcopy_handle_run(),
> > before it schedules loadvm_postcopy_handle_run_bh(), and only the BH
> > starts the VM or moves it to RUN_STATE_PAUSED. Management reacting to
> > the destination's postcopy-active event can therefore still find the
> > VM in RUN_STATE_INMIGRATE, where blockdev-add creates inactive nodes
> > and attaching a device to them fails with "Block node is read-only".
> > 
> > Move the transition to the end of the run BH, after vm_start() or
> > runstate_set(), as process_incoming_migration_bh() does for precopy
> > COMPLETED. Without a return path the listen thread enters
> > POSTCOPY_ACTIVE directly, and the fast snapshot load path switches
> > right after scheduling the BH; in both cases the state is no longer
> > POSTCOPY_DEVICE when the BH runs and the transition is a no-op.
> > 
> > Signed-off-by: Denis V. Lunev <den@openvz.org>
> > Cc: Peter Xu <peterx@redhat.com>
> > Cc: Fabiano Rosas <farosas@suse.de>
> > Cc: Juraj Marcin <jmarcin@redhat.com>
> > ---
> >  migration/savevm.c | 11 ++++++-----
> >  1 file changed, 6 insertions(+), 5 deletions(-)
> 
> I'll defer to Peter's judgment on this one and 4/5, but the
> descriptions in the cover letter and commit message make sense to
> me. Meanwhile, I'm setting up to play with 3 and 5/5 to see if I can
> review those tests for catching the issues documented here, even if
> I'm less comfortable being the sole reviewer on the code changes that
> got them to pass.

Sorry for the late response, this looks ok to me,

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu

