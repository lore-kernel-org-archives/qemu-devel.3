Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C209606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SNwGGAYz;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PD3bRL0S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeBsc-00057o-5O; Thu, 17 Dec 2026 08:50:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xeBsY-00056b-4j
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:50:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xeBsT-00026o-Mr
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 08:50:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797515435;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=xcvTjOkH6Nfj02IxNxrzyLusJ/lmhdjSFweuhqthUpQ=;
 b=SNwGGAYzNC/YBapTL1/O2Gihu1j1C7fy7pjCikbh7mYht6/PLjtxwezMU0lXP3/19K3GY+
 w+dYWi1S7fiPgHSf/xbS7uNMTS9NqEmzBWUVKv9gwSLsJx409XrPm2O2mdmO2I6V/Anx5c
 LvQxajJfAFDm51OpZRYvx7lUAKgVkP4=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-207-JElSYuiVPHWP_oPNYTKkxw-1; Thu, 17 Dec 2026 13:50:32 +0000
X-MC-Unique: JElSYuiVPHWP_oPNYTKkxw-1
X-Mimecast-MFC-AGG-ID: JElSYuiVPHWP_oPNYTKkxw_1797515432
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-544019b1831so14087231cf.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 05:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797515432; x=1798120232; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xcvTjOkH6Nfj02IxNxrzyLusJ/lmhdjSFweuhqthUpQ=;
 b=PD3bRL0Sc3J+1mjU9I7a8h5lvH8OIq/Z0ICwtwS2UE8idp0e977CIZHBzPM8JxXveo
 d3JTwsZeHlQ5kevrEx0sUph1gcwRfoJcRbxP0W7lz9QEHCXrb10YYLAJJXZHlu8BcvEd
 rsUQvJ/GVwfba6F46rnZ1UvoB0aVQFC4+04w19G0+/CIU0nnsrS1jSKcSlkudKV6Innh
 Vd/eokfJ7wofmae7p7xmMMyXKKpiqSgJgdwkeuG3Cs6LuOwYt2QOMwn1u8Lb02HxlnSR
 vZUQM127hvaKCQOPaUAuJ8qGYGn5Q/NdWzoPi/3Gsr54Rg6qsdOf4Ex7BQQGhJbNJy00
 6wTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797515432; x=1798120232;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xcvTjOkH6Nfj02IxNxrzyLusJ/lmhdjSFweuhqthUpQ=;
 b=Svr2enMrR+ExA2KIuhgXgXgnyUfTcP/wU4a3c6hzgAnPAJPNPnNP3Z1m4C7ByU4y2n
 XiZUD/2XJEdL/UykmwjiwCsIirBDxlCwaGUHPmq+W8a5U5MyZpmKP1p9VA8DV2HHA50H
 80xNNLL5eMDWagcG1BtuQwcsyIslNEIDvoszZ1EGLvskL4AUtzQg//uxlo5T+e89fm3O
 jZ2C3m1BCcG2t9x3w5PSHIIYTAFXqVm64qpwCrKyjHduWOOg0ezCUZd1tsLOpJdItF19
 /xAyVR6H77gIFhQL1iDVnMq2wOn6HilGjfmeQT+WbPQamz1HMbkjo2NJTXXJ8/yJBqFq
 TTQQ==
X-Gm-Message-State: AB4q+uHy0QEeGUvDFx/vcxktF54DZ4aGjnOG1Fg5YRBQh2WtUl8AZcIR
 h3jHFHJy1HKd36mws5M2PRC7kYQ1BXtRuOQ3pifBVxHoh03QOk/0VxfQC4vyKbUs/q8iU39z36O
 DOzk7ihNgQjJz9pSkPm1KaTT2p6sQ8HDPeMehd5im2TBKeWOOelvjybRW
X-Gm-Gg: AZFdTZdyeiXlMWqjjtwmASf8OApBM3YMOGfWrUoPnUWnozd9EQBkw10hKFFcNY3kLQ+
 mgXKtFxW9qB9IjjQTQkxYjaPr7pjfbO7NF+lhSMIj+0Geugsi+3DEO4JOYW2bZKdNG36kgiY/hI
 akOG1W5WdSm0N8G9fl4f+QqnRO7Gc+L8+a0ejcZiksYJhCGlV/rXn6FVLrBG2MIMZn1ZIqEM1sb
 JczQW+YazSBk8AQbpnruQawg7LrlBFy265FVi1Oj8FcDLyJGPLVK9DJJk/f3hu8/HfVhAu8kWK9
 PWJs2C+odvD7EMBrKHDFbIZW1KSoyo0N4CJ+S4nIgBfDSf0CHXq8CDJqx6MPQtz5gIzPFLyfwW2
 HrVkuGPefwswHU7WAzu2fpGLxIgvqgl6CvLYbXspsl9S0pDPfzzh/fkg=
X-Received: by 2002:a05:622a:1209:b0:560:30c3:ceb6 with SMTP id
 d75a77b69052e-56050a38872mr26125121cf.77.1797515430102; 
 Thu, 17 Dec 2026 05:50:30 -0800 (PST)
X-Received: by 2002:a05:622a:1209:b0:560:30c3:ceb6 with SMTP id
 d75a77b69052e-56050a38872mr26124471cf.77.1797515429417; 
 Thu, 17 Dec 2026 05:50:29 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5603e09d06bsm45595011cf.15.2026.12.17.05.50.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 05:50:26 -0800 (PST)
Date: Thu, 17 Dec 2026 08:50:25 -0500
From: Peter Xu <peterx@redhat.com>
To: Yanfei Xu <yanfei.xu@bytedance.com>
Cc: qemu-devel@nongnu.org, farosas@suse.de, isyanfei.xu@gmail.com,
 qemu-stable@nongnu.org
Subject: Re: [PATCH] migration/multifd: Unblock receive synchronization on
 thread exit
Message-ID: <ayPooXQYvILnrTai@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261217112024.1989663-1-yanfei.xu@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217112024.1989663-1-yanfei.xu@bytedance.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 07:20:24PM +0800, Yanfei Xu wrote:
> During migration cancellation, a receive thread can exit on EOF before
> reaching SYNC. Without its notification, the destination can remain
> blocked in multifd_recv_sync_main() indefinitely.
> 
> Wake the main thread on receive thread exit and propagate a sync failure
> through RAM loading. Check the exit flag before releasing the channels so
> that normal EOF after the final SYNC remains valid.
> 
> Fixes: 8b2db7f5fd95 ("migration: Start sending messages")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Yanfei Xu <yanfei.xu@bytedance.com>

Thanks for the patch, look a real issue, low priority whenever on dest qemu
since we can kill, but agree better fix it.

> ---
>  migration/multifd.c | 28 ++++++++++++++++++++++++----
>  migration/multifd.h |  2 +-
>  migration/ram.c     |  8 ++++----
>  3 files changed, 29 insertions(+), 9 deletions(-)
> 
> diff --git a/migration/multifd.c b/migration/multifd.c
> index 503014f76b..013f2cb11d 100644
> --- a/migration/multifd.c
> +++ b/migration/multifd.c
> @@ -90,6 +90,8 @@ struct {
>      /* global number of generated multifd packets */
>      uint64_t packet_num;
>      int exiting;
> +    /* Set atomically when any receive thread exits, including normal EOF. */
> +    bool thread_exit;

Maybe we don't need this extra flag besides exiting.

So we have "exiting" for both send/recv states.

On recv side, it was only set by the main thread kicking things out, no
recv thread can set it to notify the main thread instead on something wrong
in the threads.

On send side, we have multifd_send_error_propagate() allows send thread
setting it too, so multifd_send_sync_main(), aka main thread actually reads
it too trying to know when thread hits errors.  Meanwhile send threads
always kickoff main thread regardless when quit nowadays, with kicking all
sems needed, since 37c74b1dbb205.

So we should just do the same on recv?

>      /* multifd ops */
>      const MultiFDMethods *ops;
>  } *multifd_recv_state;
> @@ -1172,14 +1174,14 @@ void multifd_recv_cleanup(void)
>      multifd_recv_cleanup_state();
>  }
>  
> -void multifd_recv_sync_main(void)
> +int multifd_recv_sync_main(void)
>  {
>      int thread_count = migrate_multifd_channels();
>      bool file_based = !multifd_use_packets();
>      int i;
>  
>      if (!migrate_multifd()) {
> -        return;
> +        return 0;
>      }
>  
>      /*
> @@ -1207,6 +1209,16 @@ void multifd_recv_sync_main(void)
>      for (i = 0; i < thread_count; i++) {
>          trace_multifd_recv_sync_main_wait(i);
>          qemu_sem_wait(&multifd_recv_state->sem_sync);
> +
> +        /* A notification can also come from an exiting thread. */
> +        if (qatomic_read(&multifd_recv_state->thread_exit)) {
> +            error_report("multifd: receive thread exited before "
> +                         "synchronization completed");

Let's use bool retval and Error** when at this, then maybe similarly we can
have multifd_recv_error_propagate (similar to multifd_send_error_propagate
that we already have) to try to propate such errors.

Whether to print the error should finally rely on exit_on_error: when set
it'll do the final print, when not set, should be query-migrate's job to
look up for it.

> +            return -EIO;
> +        }
> +        if (multifd_recv_should_exit()) {
> +            return -EIO;
> +        }
>      }
>  
>      if (file_based) {
> @@ -1214,11 +1226,13 @@ void multifd_recv_sync_main(void)
>           * For file-based loading is done in one iteration. We're
>           * done.
>           */
> -        return;
> +        return 0;
>      }
>  
>      /*
> -     * Sync done. Release the channels for the next iteration.
> +     * Sync done. Release the channels for the next iteration. Do not check
> +     * thread_exit after this point: a released channel may see a normal
> +     * EOF after the final SYNC.
>       */
>      for (i = 0; i < thread_count; i++) {
>          MultiFDRecvParams *p = &multifd_recv_state->params[i];
> @@ -1232,6 +1246,8 @@ void multifd_recv_sync_main(void)
>          qemu_sem_post(&p->sem_sync);
>      }
>      trace_multifd_recv_sync_main(multifd_recv_state->packet_num);
> +
> +    return 0;
>  }
>  
>  static int multifd_device_state_recv(MultiFDRecvParams *p, Error **errp)
> @@ -1449,6 +1465,10 @@ static void *multifd_recv_thread(void *opaque)
>          multifd_recv_terminate_threads(local_err);
>      }
>  
> +    /* Wake the main thread if it is waiting for this channel to sync. */
> +    qatomic_set(&multifd_recv_state->thread_exit, true);
> +    qemu_sem_post(&multifd_recv_state->sem_sync);
> +
>      rcu_unregister_thread();
>      trace_multifd_recv_thread_end(p->id, p->packets_recved);
>  
> diff --git a/migration/multifd.h b/migration/multifd.h
> index fbc35702b0..65ba979992 100644
> --- a/migration/multifd.h
> +++ b/migration/multifd.h
> @@ -43,7 +43,7 @@ void multifd_recv_cleanup(void);
>  void multifd_recv_shutdown(void);
>  bool multifd_recv_all_channels_created(void);
>  bool multifd_recv_new_channel(QIOChannel *ioc, Error **errp);
> -void multifd_recv_sync_main(void);
> +int multifd_recv_sync_main(void);
>  int multifd_send_sync_main(MultiFDSyncReq req);
>  bool multifd_queue_page(RAMBlock *block, ram_addr_t offset);
>  bool multifd_recv(void);
> diff --git a/migration/ram.c b/migration/ram.c
> index e6db3bf523..e3c699a69f 100644
> --- a/migration/ram.c
> +++ b/migration/ram.c
> @@ -4485,8 +4485,8 @@ static int ram_load_precopy(QEMUFile *f)
>               * (including all the guest memory pages within) are fully
>               * loaded after this sync returns.
>               */
> -            if (migrate_mapped_ram()) {
> -                multifd_recv_sync_main();
> +            if (migrate_mapped_ram() && !ret) {

I'd suggest not doing nested ret usage, better check retval every time and
fail immediately if set.

> +                ret = multifd_recv_sync_main();
>              }
>              break;
>  
> @@ -4513,7 +4513,7 @@ static int ram_load_precopy(QEMUFile *f)
>              }
>              break;
>          case RAM_SAVE_FLAG_MULTIFD_FLUSH:
> -            multifd_recv_sync_main();
> +            ret = multifd_recv_sync_main();
>              break;
>          case RAM_SAVE_FLAG_EOS:
>              /* normal exit */
> @@ -4524,7 +4524,7 @@ static int ram_load_precopy(QEMUFile *f)
>                   * parsing ramblocks. Always ignore EOS for it.
>                   */
>                  !migrate_mapped_ram()) {
> -                multifd_recv_sync_main();
> +                ret = multifd_recv_sync_main();
>              }
>              break;
>          case RAM_SAVE_FLAG_HOOK:
> -- 
> 2.20.1
> 

-- 
Peter Xu

