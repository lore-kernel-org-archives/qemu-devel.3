Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F468606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TEe/jx8b;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mPGLVOvz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdceE-0003uN-GV; Tue, 15 Dec 2026 19:13:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdceB-0003sI-Tk
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:13:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xdce8-00032i-NM
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:13:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797380006;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=mRIROi0vELVq460aDIycOnHoqTzFuJWyQjYgI9JEzPI=;
 b=TEe/jx8bwcBF0cEn6d8oB+cuZ4R5dvzi9oPUspMrQL84Zb6nJkdWKFAVtq8LpWR+XGpWzv
 3Ii/Se4N+5xBQTmnNdRI4YbgrP+c8v0rgM8WA5Jz6xq9r8MWQ2MKsWEYleff0fRZFVXGj4
 9AKaDvnKc7eGvMBT4R+HIAK9gW54Ng4=
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com
 [74.125.82.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-45-dOeQFYjeNDWyP5LEDH9M8w-1; Wed, 16 Dec 2026 00:13:24 +0000
X-MC-Unique: dOeQFYjeNDWyP5LEDH9M8w-1
X-Mimecast-MFC-AGG-ID: dOeQFYjeNDWyP5LEDH9M8w_1797380004
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1383723dfddso1499884c88.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 16:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797380003; x=1797984803; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mRIROi0vELVq460aDIycOnHoqTzFuJWyQjYgI9JEzPI=;
 b=mPGLVOvzF9+Sn0LWeIlMRSdlN6zth4TMTgPBBKSV1JAcpY69p6NwSjyzw7Y3GzLGbJ
 awVOiqO9qmiCixXehy/EBiAkxW4ac6L9HdrELMPCgABHPPAP6xlX87UPuU6OFAvulyil
 okO59Z57ZIqlQOZhV29bPbzwOCqA0jRDn4hNHnkZb+5DJMJ1r7u4qwqwHwCSP+2vSeEs
 LylB5bFWS28vwf6zJdRDZPoEiWlRGjBhBk4Yt6wiT70W0QeoA8PKKTBFnRuFEl9qiFTX
 kYDlXxr14vVBAMuYSe3qBxzqczvzp94QNQVgasGXGcNA5L3AfdRr9IZsi1nrV1vd0sgD
 kp0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797380003; x=1797984803;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mRIROi0vELVq460aDIycOnHoqTzFuJWyQjYgI9JEzPI=;
 b=z85XA1sKXalCXb/0mA/4u9eJYw9ndYGxQE0c48il78lUHJwgEaeLKpeIvkKdXQ+Que
 POFwGluN1mOhIviZYRc7cpjXs5LRJ87JkJl5XKLEWtn4CzmQVEDeou36Ndhay6Sy6RL+
 4obwvszBDLj8zUiUg/aO1F9n5DByNOtSxVBAMYRdammESfPYjPql59n9omNNFj/bMpO7
 cdsdudpk/eB8c5oik9n6QlBC0WqQy4k3VfOeQnJSgtPN2IXdHApyi/HX7qTHlOPwfRav
 2JMUmfYW9sj1Kk8qXiD4W4nhkGKIYhsH0YI/rA/A565XfwUTCjAgKR/pyu6mEv9JwNBl
 vQ2Q==
X-Gm-Message-State: AB4q+uHgjUHx0tgCHs4hlK9x+sSyS4kT0Go6KyKSV2llb450A7K6arm4
 hrt+VL2hri1z8UWJgT3dN+ROeKCsYvRZGIOeD1OZ7/nkZ03NdC96L4emyUMbqM7GHMBweAP9pDP
 sRD7F9HY4AQCNCtVN+HDZD1k5E7L8t3ExvCD8HqN8rI5lbaVWb8lTDV7r
X-Gm-Gg: AZFdTZfa/qDa3IPMAiV577a8ViE81DRtkNZqvIKT5DZyDNIl1sB3K5okGFQ+6ebMrp4
 Z1owF5i5w4edaxPipazVRnOy4KZwYN0b/nSHvJeV7nQs7IFBCx0HYf2xMMyxmHgNuWOvzW2rDOQ
 TiIkzJryTbs3dQgrPem+UQYF6OqeFYRknHyz0vkn6dtHTmROobK3VLUbtSiOR1hA1g7RjV2WjOk
 DHb1RwKr5+XeIkjbwmw5y/cMtU6IxqDq8Ri8jxlX9Ny9p17HeBlFUjBe5KaVMhTaWYGVx0IPuWl
 SmiuJzICJOtRHZpr/w+Aq2vX9At36Ccv1J09WQAw4X8ymk/rTXIEDWRQbAOfMM4iRHs0hGG/fXV
 qmPEpW4GZ10zY0p/RZbDKBfxnuQ9x8c9nZP8LIiHsxL/n/KDTvk1jX6w=
X-Received: by 2002:a05:7023:d21c:10b0:1b7:7fa4:6976 with SMTP id
 a92af1059eb24-1b8e1d60a40mr500228c88.0.1797380003295; 
 Tue, 15 Dec 2026 16:13:23 -0800 (PST)
X-Received: by 2002:a05:7023:d21c:10b0:1b7:7fa4:6976 with SMTP id
 a92af1059eb24-1b8e1d60a40mr500199c88.0.1797380002605; 
 Tue, 15 Dec 2026 16:13:22 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b784187b86sm6876335c88.3.2026.12.15.16.13.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 16:13:22 -0800 (PST)
Date: Tue, 15 Dec 2026 19:13:20 -0500
From: Peter Xu <peterx@redhat.com>
To: "Denis V. Lunev" <den@openvz.org>
Cc: qemu-devel@nongnu.org, Fabiano Rosas <farosas@suse.de>,
 Juraj Marcin <jmarcin@redhat.com>
Subject: Re: [PATCH v2 1/5] migration/postcopy: report COMPLETED only after
 the run BH has run
Message-ID: <ayHXoKJhoIm5yHaF@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261110183257.2930908-1-den@openvz.org>
 <20261110183257.2930908-2-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261110183257.2930908-2-den@openvz.org>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 10, 2026 at 07:32:53PM +0100, Denis V. Lunev wrote:
> From: Denis V. Lunev <den@openvz.org>
> 
> The postcopy listen thread waits for main_thread_load_event before it
> reports COMPLETED. That event is set as soon as qemu_loadvm_state_main()
> returns in the main thread, while the run state is changed later, in
> loadvm_postcopy_handle_run_bh(). The listen thread can therefore report
> COMPLETED while the VM is still in RUN_STATE_INMIGRATE, easily so in a
> bitmap-only postcopy where it has little to load.
> 
> Management reacting to COMPLETED then finds the VM still incoming: a
> blockdev-add creates an inactive node, since bds_tree_init() forces
> BDRV_O_INACTIVE in RUN_STATE_INMIGRATE, and attaching a device to it
> fails with "Block node is read-only". Precopy gets this right:
> process_incoming_migration_bh() changes the run state before it reports
> COMPLETED.
> 
> Once CMD_POSTCOPY_RUN has scheduled the run BH, set the event at the
> end of the BH instead. qemu_loadvm_state() keeps setting it in every
> other case, including a load that failed before CMD_POSTCOPY_RUN. The
> postcopy state it checks only becomes RUNNING on the main thread, right
> before the BH is scheduled.
> 
> Signed-off-by: Denis V. Lunev <den@openvz.org>
> Cc: Peter Xu <peterx@redhat.com>
> Cc: Fabiano Rosas <farosas@suse.de>
> Cc: Juraj Marcin <jmarcin@redhat.com>
> ---
>  migration/migration.h | 2 +-
>  migration/savevm.c    | 6 +++++-
>  2 files changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/migration/migration.h b/migration/migration.h
> index 057c85d611..b223480d28 100644
> --- a/migration/migration.h
> +++ b/migration/migration.h
> @@ -127,7 +127,7 @@ struct MigrationIncomingState {
>      QemuEvent  thread_sync_event;
>      /*
>       * Free at the start of the main state load, set as the main thread finishes
> -     * loading state.
> +     * loading state, or in postcopy once the run BH has changed the run state.
>       */
>      QemuEvent main_thread_load_event;
>  
> diff --git a/migration/savevm.c b/migration/savevm.c
> index fe94ba96e4..7d0276c1d7 100644
> --- a/migration/savevm.c
> +++ b/migration/savevm.c
> @@ -2263,6 +2263,7 @@ static void loadvm_postcopy_handle_run_bh(void *opaque)
>      }
>  
>      trace_vmstate_downtime_checkpoint("dst-postcopy-bh-vm-started");
> +    qemu_event_set(&mis->main_thread_load_event);
>  }
>  
>  /* After all discards we can start running and asking for pages */
> @@ -3148,7 +3149,10 @@ int qemu_loadvm_state(QEMUFile *f, Error **errp)
>      cpu_synchronize_all_pre_loadvm();
>  
>      ret = qemu_loadvm_state_main(f, mis, errp);
> -    qemu_event_set(&mis->main_thread_load_event);
> +    /* Otherwise loadvm_postcopy_handle_run_bh() sets it */

This comment is still helpful, but didn't state the fact that it only
covers some special failure case that may stuck the listen thread.  In
succeed cases, AFAIU the RUN handler always kicks it.

Then, if it's only about failure, IMO we can kick this event only when we
need it:

diff --git a/migration/postcopy-ram.c b/migration/postcopy-ram.c
index 5509cbdcb8..be566bcadc 100644
--- a/migration/postcopy-ram.c
+++ b/migration/postcopy-ram.c
@@ -2494,6 +2494,9 @@ int postcopy_incoming_cleanup(MigrationIncomingState *mis)
 {
     int rc = 0;

+    /* Make sure either the listen thread isn't stuck */
+    qemu_event_set(&mis->main_thread_load_event);
+
     if (mis->have_listen_thread) {
         qemu_thread_join(&mis->listen_thread);
         mis->have_listen_thread = false;

That avoids both the postcopy_state_get() which smells flacky on its own,
or adhoc place we kick this event which it's not 100% clear if it covers
all the failures.

Would this looks better?

PS: I believe the line can also be moved into the have_listen_thread check,
I just kept it there to keep alignment between the postcopy and fast load
features, but either way seems good.

Thanks,

> +    if (postcopy_state_get() != POSTCOPY_INCOMING_RUNNING) {
> +        qemu_event_set(&mis->main_thread_load_event);
> +    }
>  
>      trace_qemu_loadvm_state_post_main(ret);
>  
> 
> base-commit: 723622bedb0b423de7d1c61ebbe6e7a71934949c
> prerequisite-patch-id: 67b7337e86202ef7509fc53ff8915a814a477e3b
> -- 
> 2.53.0
> 

-- 
Peter Xu

