Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0F1606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ADCUYhbv;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hip8s4sE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdohF-0001TU-Jd; Wed, 16 Dec 2026 08:05:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdohC-0001Sh-I5
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:05:26 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdohA-0005m9-E0
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 08:05:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797426322;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=vnLuf3rIhV/vW0liN2Dfi2MJRDqm863O3ESDpY748sE=;
 b=ADCUYhbvoAR2iKl5TLusnAtYMTvmh+KL39PrW9IljJE5is4xke8w3hj+s0AEwUS9EgYDF9
 IFQ12wnqmUTWGgTrp2PfvTCePAHUr0IClt1OWK71q8nEe8vnIpmAmncyT/lA7AkuMSaKf2
 sn/3kgh8ksEZSAjHJz09gkjJIH1krrQ=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-396-zhseZ-NxOkGm_Dl7Ojct9A-1; Wed, 16 Dec 2026 13:05:20 +0000
X-MC-Unique: zhseZ-NxOkGm_Dl7Ojct9A-1
X-Mimecast-MFC-AGG-ID: zhseZ-NxOkGm_Dl7Ojct9A_1797426320
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-92422c9f7fdso21067246d6.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 05:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797426320; x=1798031120; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vnLuf3rIhV/vW0liN2Dfi2MJRDqm863O3ESDpY748sE=;
 b=hip8s4sEYDjy7OI97TByODcLJXUA8/Dw1BjQ2jsQSfiHsPHUEKNxizTzShrdXQW6xZ
 ePJ4wT+RrLqol/HdyNYozSGg7mlTMq4FIM1yDswI4AnPZ+nujZPdyk1pF/7RP+pjpA93
 z4jaI/IGbutUtAHxfEfe/nogX+brwlgahqunsajDpLpxIa6uBtQFhhVSUVXqDo3ALfpW
 LcwY7L8H7N2bcHGoLIEe77hg0JZBam+8XMXi2XbwZRKPQAl4CGeDStn31Q/Sunpslydl
 k6eMQGhDuh5DFxqjlomqhry+9vCDOZ2IMbtQhpWj/W248VC0cYjxuBf2tBcl0Pw0rDZi
 YNWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797426320; x=1798031120;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vnLuf3rIhV/vW0liN2Dfi2MJRDqm863O3ESDpY748sE=;
 b=z04jX3X9+GACM0NVGomAST/avlI9Q7mME0x3oO667eglGDe3rFQ+/9XJ2O6eOAdVwQ
 26hkNf42ph6CP/RjaVH7FXaHOLB2bMKei0jI7HUv5A5dFZXamgjSIZEGZgTQU2mPFck8
 rMP1l5PJQA6+bliqvmx3j9HhSNrmAn2cjcU3b6d0QRgo9EpaQRDA9ge0RvzyOq5CMloi
 x52H67h5dFGIuzsTiUVyRoPQ27AblsXo1QLu+lENt59h2Yh//e/tAQSCwPWbfmTumeTC
 lgGmBKrls5Tt3QBuayzOaMT9rJINuX5rMzTlkSqYcJH3sbKTBj5BT5bLRXgAdq97w09R
 WBaA==
X-Gm-Message-State: AB4q+uHOlXpKmU8ozSvvdNte989FbGE50edEP0lVOsrARFh4iUErc2uo
 RF8klixFgheU2tEqhHmo6GFi5p87diPnjI4sWuwldYI90x/tLKT4XUwbW5M1RZQDmAWTskl9a9a
 DA+ywfQ/f4PNYnoktStJ8wsLbD+YAuiEW4nZJmJJcSjX3MCPA85we2jrs
X-Gm-Gg: AZFdTZfmsNS43bSmPCiLXNUO2fsADUNyAdS2pXD8L2jEGiQX5+oGNBfXg8NtlSOdmz1
 jQcODZ3OugxcJb5kwDFojCo2qaqf/b0qkrA3oWubMEvLvwiX/0FUAqsymwkKAcojobYPTakXOyU
 yujDqHCVcp1SXhwpKAXa2w9CZbvrbcag4G0MFrYzIyP0IyU6ys0GKSmbEKfD6mU/2fIxX1a64YQ
 0WIn7q4mmHpU87Jtpuf7oldJlNtDrCVppyzm0US7skbSsP9kO9bARfBWHHk8gLgTVqhhw3iXstV
 twvB5iPlno3+pzUL99FtxbVuGS7PRmmJxf/6qER90wVe4s5OfwXD7JU1v3m+HD40x6iUtUmOfNf
 DowkkKDnLNMj0uhnIBdWKU4Yu/SU0/b6DfAjUxtjcE0MZlOYTQfDKc3Y=
X-Received: by 2002:a05:6214:1310:b0:921:9873:214b with SMTP id
 6a1803df08f44-924366a6671mr34441226d6.29.1797426319737; 
 Wed, 16 Dec 2026 05:05:19 -0800 (PST)
X-Received: by 2002:a05:6214:1310:b0:921:9873:214b with SMTP id
 6a1803df08f44-924366a6671mr34440636d6.29.1797426319096; 
 Wed, 16 Dec 2026 05:05:19 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-924357fa9f0sm18456746d6.20.2026.12.16.05.05.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 05:05:18 -0800 (PST)
Date: Wed, 16 Dec 2026 08:05:17 -0500
From: Peter Xu <peterx@redhat.com>
To: "Denis V. Lunev" <den@openvz.org>
Cc: qemu-devel@nongnu.org, Fabiano Rosas <farosas@suse.de>,
 Juraj Marcin <jmarcin@redhat.com>
Subject: Re: [PATCH v2 3/5] tests/qtest/migration: check the destination run
 state in postcopy tests
Message-ID: <ayKMjaeokjd6hb9d@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261110183257.2930908-1-den@openvz.org>
 <20261110183257.2930908-4-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261110183257.2930908-4-den@openvz.org>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

On Tue, Nov 10, 2026 at 07:32:55PM +0100, Denis V. Lunev wrote:
> From: Denis V. Lunev <den@openvz.org>
> 
> The destination must not report postcopy-active or completed while it
> is still in RUN_STATE_INMIGRATE. The destination autostarts in these

Good to add the test, but here I'm not sure if we should see complete.

The goal of postcopy test is we must always switch to postcopy-active
rather than completing early to provide the postcopy coverage, that is what
we do with migrate_postcopy_prepare() on migrate_ensure_non_converge().

So I wonder if we should assert postcopy-active alone, or it means postcopy
phase was wrongly bypassed somehow which invalidated the test.

> tests, so the run state change emits RESUME and the order is visible in
> the event stream: record a MIGRATION postcopy-active or completed event
> seen before RESUME and fail the postcopy tests on it once the
> destination has completed.
> 
> migrate_postcopy_start() waited for the destination's RESUME with
> qtest_qmp_eventwait(), which reads events past the event callback and
> drops the ones it does not want. Poll query-status instead, so every
> destination event reaches the callback.
> 
> Signed-off-by: Denis V. Lunev <den@openvz.org>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: Fabiano Rosas <farosas@suse.de>
> Cc: Juraj Marcin <jmarcin@redhat.com>
> ---
>  tests/qtest/migration/framework.c      |  6 ++++--
>  tests/qtest/migration/migration-qmp.c  | 10 ++++++++--
>  tests/qtest/migration/migration-qmp.h  |  3 ++-
>  tests/qtest/migration/migration-util.c |  8 ++++++++
>  tests/qtest/migration/migration-util.h |  2 ++
>  5 files changed, 24 insertions(+), 5 deletions(-)
> 
> diff --git a/tests/qtest/migration/framework.c b/tests/qtest/migration/framework.c
> index b7aef6b21c..1cf18233f7 100644
> --- a/tests/qtest/migration/framework.c
> +++ b/tests/qtest/migration/framework.c
> @@ -667,6 +667,8 @@ static void migrate_postcopy_complete(QTestState *from, QTestState *to,
>      MigrationTestEnv *env = migration_get_env();
>  
>      wait_for_migration_complete(from);
> +    wait_for_migration_complete(to);
> +    g_assert(!dst_state.migrated_before_resume);
>  
>      if (args->start.suspend_me) {
>          /* wakeup succeeds only if guest is suspended */
> @@ -695,7 +697,7 @@ void test_postcopy_common(MigrateCommon *args)
>      if (migrate_postcopy_prepare(&from, &to, &hook_data, args)) {
>          return;
>      }
> -    migrate_postcopy_start(from, to, &src_state);
> +    migrate_postcopy_start(from, to, &src_state, &dst_state);
>      migrate_postcopy_complete(from, to, hook_data, args);
>  }
>  
> @@ -842,7 +844,7 @@ void test_postcopy_recovery_common(MigrateCommon *args,
>      migrate_set_parameter_int(from, "max-postcopy-bandwidth", 4096);
>  
>      /* Now we start the postcopy */
> -    migrate_postcopy_start(from, to, &src_state);
> +    migrate_postcopy_start(from, to, &src_state, &dst_state);
>  
>      /*
>       * Wait until postcopy is really started; we can only run the
> diff --git a/tests/qtest/migration/migration-qmp.c b/tests/qtest/migration/migration-qmp.c
> index 437b5eaeff..77befe1027 100644
> --- a/tests/qtest/migration/migration-qmp.c
> +++ b/tests/qtest/migration/migration-qmp.c
> @@ -549,10 +549,16 @@ void migrate_cancel(QTestState *who)
>  }
>  
>  void migrate_postcopy_start(QTestState *from, QTestState *to,
> -                            QTestMigrationState *src_state)
> +                            QTestMigrationState *src_state,
> +                            QTestMigrationState *dst_state)
>  {
>      qtest_qmp_assert_success(from, "{ 'execute': 'migrate-start-postcopy' }");
>  
>      wait_for_stop(from, src_state);
> -    qtest_qmp_eventwait(to, "RESUME");
> +
> +    /* Poll so that every destination event passes the event callback */
> +    while (!dst_state->resume_seen) {
> +        qtest_qmp_assert_success(to, "{ 'execute': 'query-status' }");
> +        g_usleep(1000);
> +    }

I am slightly confused, why "poll so that every event passes the event
callback"?

Can we simply wait on event "migration/postcopy-active", then "resume"?

If what you're saying is about qtest_qmp_eventwait() may stop feeding
events to eventCB(), it sounds like a libqtest bug we should fix.

>  }
> diff --git a/tests/qtest/migration/migration-qmp.h b/tests/qtest/migration/migration-qmp.h
> index 940ffd5950..f275cd7692 100644
> --- a/tests/qtest/migration/migration-qmp.h
> +++ b/tests/qtest/migration/migration-qmp.h
> @@ -46,6 +46,7 @@ void migrate_continue(QTestState *who, const char *state);
>  void migrate_recover(QTestState *who, const char *uri);
>  void migrate_cancel(QTestState *who);
>  void migrate_postcopy_start(QTestState *from, QTestState *to,
> -                            QTestMigrationState *src_state);
> +                            QTestMigrationState *src_state,
> +                            QTestMigrationState *dst_state);
>  
>  #endif /* MIGRATION_QMP_H */
> diff --git a/tests/qtest/migration/migration-util.c b/tests/qtest/migration/migration-util.c
> index db66d8b24f..4b5663c5a6 100644
> --- a/tests/qtest/migration/migration-util.c
> +++ b/tests/qtest/migration/migration-util.c
> @@ -178,6 +178,14 @@ bool migrate_watch_for_events(QTestState *who, const char *name,
>      } else if (g_str_equal(name, "RESUME")) {
>          state->resume_seen = true;
>          return true;
> +    } else if (g_str_equal(name, "MIGRATION") && !state->resume_seen) {
> +        const char *status = qdict_get_str(qdict_get_qdict(event, "data"),
> +                                           "status");
> +
> +        if (g_str_equal(status, "postcopy-active") ||
> +            g_str_equal(status, "completed")) {
> +            state->migrated_before_resume = true;
> +        }
>      }
>  
>      return false;
> diff --git a/tests/qtest/migration/migration-util.h b/tests/qtest/migration/migration-util.h
> index 694773e594..f195aeea48 100644
> --- a/tests/qtest/migration/migration-util.h
> +++ b/tests/qtest/migration/migration-util.h
> @@ -22,6 +22,8 @@ typedef struct QTestMigrationState {
>      bool resume_seen;
>      bool suspend_seen;
>      bool suspend_me;
> +    /* postcopy-active or completed reported before RESUME */
> +    bool migrated_before_resume;
>  } QTestMigrationState;
>  
>  bool migrate_watch_for_events(QTestState *who, const char *name,
> -- 
> 2.53.0
> 

-- 
Peter Xu

