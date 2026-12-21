Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5366E606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YIMQHQ+7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=hHCOgELB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xffv2-0002dk-Pj; Mon, 21 Dec 2026 11:07:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xffv0-0002dS-UL
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 11:07:23 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xffux-0001aD-Hw
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 11:07:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797869236;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=zcICiBDj/KZzG7t5ETOBd+P/qK7Y6DuwBpHlO1D6Pik=;
 b=YIMQHQ+7kN/bJSfASI7r4J1FmnuxW+pHY9vRFKIchd/+vhbwi59BVlObkfH6wkUNJAH0Rd
 LDWFmfPHIDlaWg/YxCIM627H82Cn1MO9M+wnsaVMB5lPlAaji1C5BiUhAynmuJ/vaFarMe
 R8ZlYliXHoVdvSXAg0BcODeo/piRQi4=
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-195-QOONtVLGNRqjm-RHDhF0vw-1; Mon, 21 Dec 2026 16:07:14 +0000
X-MC-Unique: QOONtVLGNRqjm-RHDhF0vw-1
X-Mimecast-MFC-AGG-ID: QOONtVLGNRqjm-RHDhF0vw_1797869234
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-95275a70b81so46942785a.0
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 08:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797869234; x=1798474034; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zcICiBDj/KZzG7t5ETOBd+P/qK7Y6DuwBpHlO1D6Pik=;
 b=hHCOgELBfFAtsF8VULa9RBgRLBWa55tyhjB4lLETV03sAImZTxMseG0g5eRWB5E2u0
 5tasbHYVth6GsWwTPLGH6pxm51RX8BZ4xcIHw+GpnBvtw5kj1jnOxvWGSiVDfhX9NOUC
 0pCMHtlIbSFVCyVpAPbto3AlADRLKTO17QK1eKGBPo1zGdCzdsbSKAkqoT+fhpRZ+LWq
 eq6QAWLLaJ/jjMwcZ/nCrNjXYKDfCDOg/bKEH7kIL5a5KycgHYqGmnpsXELTNgF1z8AO
 jD2APXPJ5A78EVtVSQYq9xLdh7nsBcpVNI7z2Tyfkjz84QONfg4/u3gJg5fnDe1uB5sQ
 RE7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797869234; x=1798474034;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zcICiBDj/KZzG7t5ETOBd+P/qK7Y6DuwBpHlO1D6Pik=;
 b=Eve8Bi0ULyKPu8SgQlYkIfQGV7QFHxRp7Wq58STsvseKd9jv0vQ02aostJ8462l+EA
 KovDYqVTST7lHI/rPHGcfz09M9bAz6TBrs6htY9q/5KR6IBJqL7NM45ULBRjZ+8O2W1V
 BdNXd9wyFxcr72yrd8+AJ9AkC6u+NlC4OLp0iOFanZdZj9fbHcLEG+ykzOnmaSrWdMs7
 fZikFlSJquGGg9zT6ngZQvdNALurqYDQNGuk9MgOWLP4pze8zzWDeXAhixZOY9LgS9YD
 e47jOAWEYk08xXc5DU3/DzKLqfNKmx+FyeH0BhD32neSWw5khUsdPuPj9BSA5RZaG/EM
 +v/g==
X-Gm-Message-State: AB4q+uFWvEo5gZYulqssnNMnNnDpuGY/3Hz/T6/Rxi7NESWsKeC/gU2p
 mm1aQ3HigsPoxo/AwBq4esXq5E5uOwrtF8fcpn13xaZnld6+9DRx9ZR2I6d2FKy8lbsDVvMg2rw
 /j0BZqv2yISJEy6g35loZFDacIRxvNQ5HUbBhp6V8I/RG+YLUWuesfDma
X-Gm-Gg: AZFdTZfkmHs8oM7mGobaWmIV6SHNR9AKkfX1sKBkBtJoQ2aYEd7u45TdYzbLis6u8YA
 2z75fGq0snBo+XhNXsgwhVQ+uuL8hiLWaWg5cSm8cXGKvSak71U8BN77vOCPOvaWYCzT/G2wbIS
 ZclllUnjaXTXj8bansIm2bFte/PIOskphy4YrGcc2RjfTc0z+Fd0uXITTe5p8CVnQzI0Y4/NgZx
 hxm8ppZVcGbgtlueMye535wpZUC7eoF0B15xojosZDYIMP8wGPXBJs9yefDvHAZiLkdp4Gd+fk0
 jYLiYPJeQK+sZQfZPdBBMiNQel4wAoZ+QQUyO1/Vp4ohmfOfYGotH+aLeqninhvE8if7YCWtyDd
 IEB9GOSJvJLQ3HFk1MUfU7MUwo8q1yybV1qOA2ZMImdByGwYIFWBj46g=
X-Received: by 2002:a05:620a:460b:b0:94a:d25c:ac40 with SMTP id
 af79cd13be357-9559e5187b7mr104214585a.2.1797869234018; 
 Mon, 21 Dec 2026 08:07:14 -0800 (PST)
X-Received: by 2002:a05:620a:460b:b0:94a:d25c:ac40 with SMTP id
 af79cd13be357-9559e5187b7mr104205585a.2.1797869233411; 
 Mon, 21 Dec 2026 08:07:13 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95316516c2dsm407128685a.10.2026.12.21.08.07.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:07:12 -0800 (PST)
Date: Mon, 21 Dec 2026 11:07:11 -0500
From: Peter Xu <peterx@redhat.com>
To: "Denis V. Lunev" <den@openvz.org>
Cc: qemu-devel@nongnu.org, Fabiano Rosas <farosas@suse.de>,
 Paolo Bonzini <pbonzini@redhat.com>, Zhao Liu <zhao1.liu@intel.com>,
 "Denis V. Lunev" <den@virtuozzo.com>
Subject: Re: [PATCH v2 4/6] migration: add post_load_mr_update to batch
 region remaps on load
Message-ID: <aylOrwiHncORYXPC@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20260911142345.3999518-1-den@openvz.org>
 <20261105172244.2804598-5-den@openvz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261105172244.2804598-5-den@openvz.org>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 05, 2026 at 06:22:42PM +0100, Denis V. Lunev wrote:
> From: Denis V. Lunev <den@openvz.org>
> 
> A post_load hook which maps or unmaps a memory region commits a memory
> transaction, and each commit regenerates the flatviews it touches at a
> cost which grows with the number of regions in the machine. A device
> which remaps per vCPU, as the Hyper-V SynIC does, pays that once per
> vCPU on the destination.
> 
> Add a post_load_mr_update callback, called after post_load, which only
> brings the device's memory regions in line with the state post_load
> restored. During a load the calls are queued and made in stream order
> inside one memory transaction, once the device state has been read and
> before the guest can start: at the end of qemu_loadvm_state() for
> precopy, snapshot and xen loads, and for postcopy in the POSTCOPY_RUN
> handler, before the bottom half which starts the guest is scheduled.
> The queue is run even when the load fails, as the calls would have been
> made inline.
> 
> The update is a callback of its own rather than a way to defer
> post_load, so that only the region work moves and the device state
> other sections read is restored where it always was. What may go in it
> is then checkable by reading it: nothing else in the load may depend on
> the regions it maps, and a lookup made during the batch resolves
> against the topology from before it. It cannot fail, so error reporting
> of the load is unchanged.
> 
> The batch spans the load rather than one device because a remap which
> repeats per vCPU sits in a per-vCPU section, and no smaller unit of the
> stream covers the repeats.
> 
> Only the thread which opened the batch queues. The postcopy listen
> thread, which reads the stream while the package is processed, makes
> any call it reaches at once.
> 
> CC: Peter Xu <peterx@redhat.com>
> CC: Fabiano Rosas <farosas@suse.de>
> CC: Paolo Bonzini <pbonzini@redhat.com>
> CC: Zhao Liu <zhao1.liu@intel.com>
> Signed-off-by: Denis V. Lunev <den@virtuozzo.com>
> ---
>  include/migration/vmstate.h |  30 ++++++++++
>  migration/savevm.c          |  12 ++++
>  migration/vmstate.c         |  50 +++++++++++++++++
>  tests/unit/test-vmstate.c   | 109 ++++++++++++++++++++++++++++++++++++
>  4 files changed, 201 insertions(+)
> 
> diff --git a/include/migration/vmstate.h b/include/migration/vmstate.h
> index 2901877308..9f7ae1a224 100644
> --- a/include/migration/vmstate.h
> +++ b/include/migration/vmstate.h
> @@ -305,6 +305,19 @@ struct VMStateDescription {
>      bool (*pre_load_errp)(void *opaque, Error **errp);
>      int (*post_load)(void *opaque, int version_id);
>      bool (*post_load_errp)(void *opaque, int version_id, Error **errp);
> +
> +    /*
> +     * Maps, unmaps or moves the device's memory regions to match the state
> +     * restored by .post_load() or .post_load_errp(), and does nothing else.
> +     *
> +     * Called after the post_load hook. During a load the calls are batched:
> +     * they run once the device state has been read and before the guest can
> +     * start, in stream order, inside one memory transaction, so the load
> +     * rebuilds the topology once rather than once per call. Nothing else in
> +     * the load may depend on the regions mapped here, and a lookup made
> +     * during the batch resolves against the topology from before it.
> +     */
> +    void (*post_load_mr_update)(void *opaque);

What I wanted to suggest is slightly different.  It's not only about a
naming change, but an API that can really only add subregions, nothing
else.

It could be something like a list of items, each item looks like:

typedef struct {
    MemoryRegion *parent;
    MemoryRegion *child;
    uint64_t      offset;
    ... // maybe some extra info, like priority?
} DelayedMRUpdate;

Rather than fn(opaque) to be the item.

So what I wanted to do is to make it impossible to be abused by anything
except "adding a subregion MR X to parent region Y".  It's because
migration devs don't review device codes normally, and I don't know what to
do later if special hooks slipped into QEMU code base that does more than
that... taking advantage of "this operation is postponed".

In device code, it can register these objects to a list somehow, and it
should be applied in one shot at EOF of qemu_loadvm_state_main().  That's
where post_load() can ever happen with either END/FULL.  It should also
avoid explicit call to loadvm_run_mr_updates() because it should only do it
there once.

IOW, in my mind it was a migration side change only; it shouldn't need to
touch memory at all.  VMSD can request "please help me do subregions but
postpone it until the end (basically, EOF)", then migration core does the
injection in a batch later after EOF.

Would this work?

>      int (*pre_save)(void *opaque);
>      bool (*pre_save_errp)(void *opaque, Error **errp);
>  
> @@ -1291,6 +1304,23 @@ bool vmstate_save_vmsd(QEMUFile *f, const VMStateDescription *vmsd,
>  
>  bool vmstate_section_needed(const VMStateDescription *vmsd, void *opaque);
>  
> +/**
> + * vmstate_mr_update_batch_begin: Batch post_load_mr_update calls
> + *
> + * Until vmstate_mr_update_batch_end(), a post_load_mr_update call reached
> + * from the calling thread is queued rather than made. Other threads still
> + * make it at once.
> + */
> +void vmstate_mr_update_batch_begin(void);
> +
> +/**
> + * vmstate_mr_update_batch_end: Make the queued post_load_mr_update calls
> + *
> + * Makes them in the order they were queued. Does nothing if no batch is
> + * open.
> + */
> +void vmstate_mr_update_batch_end(void);
> +
>  #define  VMSTATE_INSTANCE_ID_ANY  -1
>  
>  /* Returns: 0 on success, -1 on failure */
> diff --git a/migration/savevm.c b/migration/savevm.c
> index ac48db7754..910199b868 100644
> --- a/migration/savevm.c
> +++ b/migration/savevm.c
> @@ -2226,6 +2226,13 @@ static int loadvm_postcopy_handle_listen(MigrationIncomingState *mis,
>      return rc;
>  }
>  
> +static void loadvm_run_mr_updates(void)
> +{
> +    memory_region_transaction_begin();
> +    vmstate_mr_update_batch_end();
> +    memory_region_transaction_commit();
> +}
> +
>  static void loadvm_postcopy_handle_run_bh(void *opaque)
>  {
>      MigrationIncomingState *mis = opaque;
> @@ -2276,6 +2283,8 @@ static int loadvm_postcopy_handle_run(MigrationIncomingState *mis, Error **errp)
>          return -1;
>      }
>  
> +    loadvm_run_mr_updates();
> +
>      /* We might be already in POSTCOPY_ACTIVE if there is no return path */
>      if (mis->state == MIGRATION_STATUS_POSTCOPY_DEVICE) {
>          migrate_set_state(&mis->state, MIGRATION_STATUS_POSTCOPY_DEVICE,
> @@ -3153,9 +3162,12 @@ int qemu_loadvm_state(QEMUFile *f, Error **errp)
>       * vm_prepare_start() closes it again before anything runs.
>       */
>      flatview_dispatch_defer_begin();
> +    vmstate_mr_update_batch_begin();
>  
>      ret = qemu_loadvm_state_main(f, mis, errp);
>  
> +    loadvm_run_mr_updates();
> +
>      flatview_dispatch_defer_end();
>  
>      qemu_event_set(&mis->main_thread_load_event);
> diff --git a/migration/vmstate.c b/migration/vmstate.c
> index 24004565bf..f4a3ae3552 100644
> --- a/migration/vmstate.c
> +++ b/migration/vmstate.c
> @@ -18,6 +18,7 @@
>  #include "qobject/json-writer.h"
>  #include "qemu-file.h"
>  #include "qemu/bitops.h"
> +#include "qemu/coroutine-tls.h"
>  #include "qemu/error-report.h"
>  #include "trace.h"
>  
> @@ -250,6 +251,51 @@ static bool vmstate_load_field(QEMUFile *f, void *pv, size_t size,
>      return true;
>  }
>  
> +typedef struct VMStateMRUpdate {
> +    void (*fn)(void *opaque);
> +    void *opaque;
> +    QSIMPLEQ_ENTRY(VMStateMRUpdate) entry;
> +} VMStateMRUpdate;
> +
> +static QSIMPLEQ_HEAD(, VMStateMRUpdate) vmstate_mr_updates =
> +    QSIMPLEQ_HEAD_INITIALIZER(vmstate_mr_updates);
> +QEMU_DEFINE_STATIC_CO_TLS(bool, vmstate_mr_update_batching);

I'm also not sure why this needs to be per-thread even if with the current
approach..

Thanks,

> +
> +void vmstate_mr_update_batch_begin(void)
> +{
> +    assert(!get_vmstate_mr_update_batching());
> +    assert(QSIMPLEQ_EMPTY(&vmstate_mr_updates));
> +    set_vmstate_mr_update_batching(true);
> +}
> +
> +void vmstate_mr_update_batch_end(void)
> +{
> +    VMStateMRUpdate *u;
> +
> +    set_vmstate_mr_update_batching(false);
> +
> +    while ((u = QSIMPLEQ_FIRST(&vmstate_mr_updates))) {
> +        QSIMPLEQ_REMOVE_HEAD(&vmstate_mr_updates, entry);
> +        u->fn(u->opaque);
> +        g_free(u);
> +    }
> +}
> +
> +static void vmstate_mr_update(const VMStateDescription *vmsd, void *opaque)
> +{
> +    VMStateMRUpdate *u;
> +
> +    if (!get_vmstate_mr_update_batching()) {
> +        vmsd->post_load_mr_update(opaque);
> +        return;
> +    }
> +
> +    u = g_new(VMStateMRUpdate, 1);
> +    u->fn = vmsd->post_load_mr_update;
> +    u->opaque = opaque;
> +    QSIMPLEQ_INSERT_TAIL(&vmstate_mr_updates, u, entry);
> +}
> +
>  static bool vmstate_post_load(const VMStateDescription *vmsd,
>                                void *opaque, int version_id, Error **errp)
>  {
> @@ -274,6 +320,10 @@ static bool vmstate_post_load(const VMStateDescription *vmsd,
>          }
>      }
>  
> +    if (vmsd->post_load_mr_update) {
> +        vmstate_mr_update(vmsd, opaque);
> +    }
> +
>      return true;
>  }
>  
> diff --git a/tests/unit/test-vmstate.c b/tests/unit/test-vmstate.c
> index 23f3173070..975032c2d7 100644
> --- a/tests/unit/test-vmstate.c
> +++ b/tests/unit/test-vmstate.c
> @@ -29,6 +29,7 @@
>  #include "../migration/qemu-file.h"
>  #include "../migration/savevm.h"
>  #include "qemu/module.h"
> +#include "qemu/thread.h"
>  #include "io/channel-file.h"
>  #include "qapi/error.h"
>  
> @@ -1561,6 +1562,113 @@ static void test_tmp_struct(void)
>      g_assert_cmpint(obj.f, ==, 8); /* From the child->parent */
>  }
>  
> +/* Batched post_load_mr_update calls */
> +
> +static int mr_order;
> +static int mr_a_post_load_ran;
> +static int mr_a_ran;
> +static int mr_b_ran;
> +
> +static int mr_a_post_load(void *opaque, int version_id)
> +{
> +    mr_a_post_load_ran = ++mr_order;
> +    return 0;
> +}
> +
> +static void mr_a_update(void *opaque)
> +{
> +    mr_a_ran = ++mr_order;
> +}
> +
> +static void mr_b_update(void *opaque)
> +{
> +    mr_b_ran = ++mr_order;
> +}
> +
> +static const VMStateDescription vmstate_mr_a = {
> +    .name = "test/mr_a",
> +    .version_id = 1,
> +    .post_load = mr_a_post_load,
> +    .post_load_mr_update = mr_a_update,
> +    .fields = (const VMStateField[]) {
> +        VMSTATE_UINT32(a, TestStruct),
> +        VMSTATE_END_OF_LIST()
> +    }
> +};
> +
> +static const VMStateDescription vmstate_mr_b = {
> +    .name = "test/mr_b",
> +    .version_id = 1,
> +    .post_load_mr_update = mr_b_update,
> +    .fields = (const VMStateField[]) {
> +        VMSTATE_UINT32(a, TestStruct),
> +        VMSTATE_END_OF_LIST()
> +    }
> +};
> +
> +static const uint8_t mr_wire[] = {
> +    /* uint32 a */ 0x00, 0x00, 0x00, 0x01,
> +    QEMU_VM_EOF,
> +};
> +
> +static void mr_reset(void)
> +{
> +    mr_order = 0;
> +    mr_a_post_load_ran = 0;
> +    mr_a_ran = 0;
> +    mr_b_ran = 0;
> +}
> +
> +static void *mr_load_thread(void *opaque)
> +{
> +    SUCCESS(load_vmstate_one(&vmstate_mr_a, opaque, 1, mr_wire,
> +                             sizeof(mr_wire)));
> +    return NULL;
> +}
> +
> +static void mr_load(const VMStateDescription *vmsd, TestStruct *obj)
> +{
> +    SUCCESS(load_vmstate_one(vmsd, obj, 1, mr_wire, sizeof(mr_wire)));
> +}
> +
> +static void test_post_load_mr_update(void)
> +{
> +    TestStruct obj = {};
> +    QemuThread thread;
> +
> +    /* Without a batch the update follows its post_load at once */
> +    mr_reset();
> +    mr_load(&vmstate_mr_a, &obj);
> +    g_assert_cmpint(mr_a_post_load_ran, ==, 1);
> +    g_assert_cmpint(mr_a_ran, ==, 2);
> +
> +    /* A batch holds the updates back, keeps their order, not post_load */
> +    mr_reset();
> +    vmstate_mr_update_batch_begin();
> +    mr_load(&vmstate_mr_a, &obj);
> +    mr_load(&vmstate_mr_b, &obj);
> +    g_assert_cmpint(mr_a_post_load_ran, ==, 1);
> +    g_assert_cmpint(mr_a_ran, ==, 0);
> +    g_assert_cmpint(mr_b_ran, ==, 0);
> +    vmstate_mr_update_batch_end();
> +    g_assert_cmpint(mr_a_ran, ==, 2);
> +    g_assert_cmpint(mr_b_ran, ==, 3);
> +
> +    /* Ending twice, as after postcopy RUN, is harmless */
> +    vmstate_mr_update_batch_end();
> +    g_assert_cmpint(mr_a_ran, ==, 2);
> +
> +    /* Another thread, like the postcopy listen thread, is not batched */
> +    mr_reset();
> +    vmstate_mr_update_batch_begin();
> +    qemu_thread_create(&thread, "mr-load", mr_load_thread, &obj,
> +                       QEMU_THREAD_JOINABLE);
> +    qemu_thread_join(&thread);
> +    g_assert_cmpint(mr_a_ran, ==, 2);
> +    vmstate_mr_update_batch_end();
> +    g_assert_cmpint(mr_a_ran, ==, 2);
> +}
> +
>  int main(int argc, char **argv)
>  {
>      g_autofree char *temp_file = g_strdup_printf("%s/vmst.test.XXXXXX",
> @@ -1605,6 +1713,7 @@ int main(int argc, char **argv)
>      g_test_add_func("/vmstate/qlist/save/saveqlist", test_save_qlist);
>      g_test_add_func("/vmstate/qlist/load/loadqlist", test_load_qlist);
>      g_test_add_func("/vmstate/tmp_struct", test_tmp_struct);
> +    g_test_add_func("/vmstate/post_load/mr_update", test_post_load_mr_update);
>      g_test_run();
>  
>      close(temp_fd);
> -- 
> 2.53.0
> 

-- 
Peter Xu

