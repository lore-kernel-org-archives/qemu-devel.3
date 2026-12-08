Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2832606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 21:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QVDeq/Ec;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZyErUqp/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb2h7-00037x-SZ; Tue, 08 Dec 2026 16:25:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xb2h6-000376-3G
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 16:25:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xb2h2-000313-Cd
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 16:25:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796765146;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=dbFC2oXliHUTn1zjTll+FJj1J1aFKE8PoPk1sHTZxp4=;
 b=QVDeq/Ec6eRkC8ZtX8ssY9NAJ+gSq3f+VKTeNFaBMcP/kJZRKqTsVpy8c3uCEEsUu35LVb
 zL8R/PIjPbk1rDaaNJybuLdjnP6aT/ZSAeUTIICJoemzBc6vGGAVpt/cf0S4Ni0RKG6Bp2
 cWobFODT8UCdjIOOd9GlpcZKvTzjKrs=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-281-uBeNXIbKNtucrN4xjWgd1Q-1; Tue, 8 Dec 2026 21:25:45 +0000
X-MC-Unique: uBeNXIbKNtucrN4xjWgd1Q-1
X-Mimecast-MFC-AGG-ID: uBeNXIbKNtucrN4xjWgd1Q_1796765144
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55d2c5f10ddso1043031cf.0
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 13:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1796765144; x=1797369944; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dbFC2oXliHUTn1zjTll+FJj1J1aFKE8PoPk1sHTZxp4=;
 b=ZyErUqp/qXNb9DwEcG//T6sxfdNcceSTmsIJJV4MFEAQKCFSuMFYp74kXLf2Lj+k3R
 UMe5TJgoEbAN6XnAHpJUxxgJuehnrzM0wc5EJL9oSkj0fZ9TawkqDe3C4JtX1sRSF+ey
 fIHHjJkpzOxqvrHH+XSYAxWd4zWHTOeaEUXNcX8o5t2tpCkw+nyzNegspnOuxAMWPR/q
 gBhkXMioChWDZfPCJ0h4XXgovm4QZ1GxSI6Ns7NIgeCq3GZfy+wgd6uc494qhmfIDLqx
 9q8Hzda+iWqjl6ZQAd9H9i988grsleBtqOoOH48BAqGMP+HwdWUSJZ7nnaecjNuB2MbO
 FEqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796765144; x=1797369944;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dbFC2oXliHUTn1zjTll+FJj1J1aFKE8PoPk1sHTZxp4=;
 b=hAlgtlN0X7IULBRJZ59FIKoEQzPVMPBEmAqav936ZSH5AsQVZEe14yXp7+2/imnHtF
 fk2KwNHVhzT0YRr+Ebh+ZcDAgMQTjTj4sy40sXXqyv2JD9eBdJiJRM0IUDXIAK5JSSgo
 ByN/P9U3T2BG1wYPMAtbNCdDj/Kk+OjHD1YTCHk2F4YeIyldrmeSBQqXw9H4PPIThEjW
 +pz1IquthLcuQReERpmJ2oqGUT+Yvugepqd8PYpXBFhrAqmmIIQZ35NOgGmkBV4U4AxY
 tziL/ZJiB8t+A4qSyR+7xSAqPt5+MtWsBbNl9tkexWfcxIJw2opSBX2AnK4Azk5P3tqO
 cyKw==
X-Forwarded-Encrypted: i=1;
 AL+hErE5MigUCpY93J6pBJKct7nErLsyFelMtOFRzVY6eV7PeWNDSifjnAo3GL1PGmbQ+pNaLwjecgr/WqnM@nongnu.org
X-Gm-Message-State: APuU4Z+H3CQGxy9+q3laz81Q6AmGrEdY69XTmJ2sYIAq6WLu19vUHk8s
 pEs0t+ak/Ig/fbDO9cpMQQ9IbOoTPcYAXPKU4anWqVe2VeAPhQGIezC2D4Dx+7ZokapQkb24dOb
 47Pw2g5QDK1XaOSq51bxFBFJyMtJYncCHW04GhXgQCt5cAgVlgWuWijdI
X-Gm-Gg: AZFdTZfK82UcfmwVqYWCYTsnNe1IwhOuN825MsCnPSIs2YrwwMhZuTCxGc1ZigNtp0l
 TALqiz5X52cfXimi9wi/Hft+9jE8djTe9o6fShpPR9eWe/5nHflXwFL8JPu6RNrkXn9gjBw78Ch
 A1oVRtgABWt5RjA6T8E2kphUceTtdwXlDRJcavluvRdxWm3P29Dip7IVECFeO9S3TGfxtB/olye
 QePKqKSSvWUzC8KCKGA1757VLAaAi2TiFKiHuWb8xHnFbiVQ6bmajNxgCZh2u9Zvkj0INfctzly
 dvV9KpGcWdYHdUhGyqmTM+ODeWiriBi8CQKAbKp+iJtqIHOi4aCjeOWRHNSfCMd6PSUwEFVQQmo
 mU4TrFOTIG2q7uiw00TDtYlSmmk/tp+w5WBFleU+SNng=
X-Received: by 2002:a05:622a:4c0d:b0:55e:29cf:65b8 with SMTP id
 d75a77b69052e-55e7da5b642mr4965341cf.58.1796765144188; 
 Tue, 08 Dec 2026 13:25:44 -0800 (PST)
X-Received: by 2002:a05:622a:4c0d:b0:55e:29cf:65b8 with SMTP id
 d75a77b69052e-55e7da5b642mr4964961cf.58.1796765143653; 
 Tue, 08 Dec 2026 13:25:43 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55e7c4b6f74sm5573801cf.28.2026.12.08.13.25.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:25:42 -0800 (PST)
Date: Tue, 8 Dec 2026 16:25:40 -0500
From: Peter Xu <peterx@redhat.com>
To: "Maciej S. Szmigiero" <mail@maciej.szmigiero.name>
Cc: Alex Williamson <alex@shazbot.org>,
 =?utf-8?Q?C=C3=A9dric?= Le Goater <clg@redhat.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Avihai Horon <avihaih@nvidia.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Glenn Miles <milesg@linux.ibm.com>, Gautam Menghani <gautam@linux.ibm.com>,
 Nicholas Piggin <npiggin@gmail.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Amit Machhiwal <amachhiw@linux.ibm.com>, qemu-arm@nongnu.org,
 qemu-ppc@nongnu.org, qemu-devel@nongnu.org
Subject: Re: [PATCH v2 07/13] runstate: Start/stop interrupt controllers
 before/after ordinary devices
Message-ID: <axh11OnR5RiLjPky@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <cover.1792758435.git.maciej.szmigiero@oracle.com>
 <eeedb2ec3c595fb060884d24733a0a4379322178.1792758436.git.maciej.szmigiero@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <eeedb2ec3c595fb060884d24733a0a4379322178.1792758436.git.maciej.szmigiero@oracle.com>
Received-SPF: pass client-ip=170.10.129.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 23, 2026 at 09:16:18PM +0200, Maciej S. Szmigiero wrote:
> @@ -813,8 +803,12 @@ int kvmppc_xive_connect(SpaprInterruptController *intc, uint32_t nr_servers,
>      memory_region_add_subregion_overlap(&xive->tm_mmio, 0,
>                                          &xive->tm_mmio_kvm, 1);
>  
> -    xive->change = qemu_add_vm_change_state_handler(
> -        kvmppc_xive_change_state_handler, xive);
> +    xive->change_start = qemu_add_vm_change_state_handler_prio_full(
> +        kvmppc_xive_change_state_start, NULL, xive,
> +        VM_CHANGE_STATE_PRI_HIGH, VM_CHANGE_STATE_DEPTH_XIVE);
> +    xive->change_stop = qemu_add_vm_change_state_handler_prio_full(
> +        kvmppc_xive_change_state_stop, NULL, xive,
> +        VM_CHANGE_STATE_PRI_NORMAL, VM_CHANGE_STATE_DEPTH_XIVE);

So this is one example I start to question myself, on why we needed this if
we have the depth info.  I meant, why we still need to specify two
different priorities for a same type of device.  We shouldn't.

The depth is exactly the info needed to solve this ordering problem.

I believe it is because we do priority-first approach, which makes sense
when we only think about VFIO and its trick on threadify the state
transition.  But then it stops making a lot of sense here.. and then it
also makes these changes very weird, requiring different PRIORITY passed
into vmstate handlers, and split start/stop.

So I'm exploring if we can still make it depth-first, then such issue
should go away.  At least, avoid specifying different priorities.

If we go back and think about the VFIO problem, it's fundamentally not
about priority, it's about asynchronous.

So I have another thought.  I apologize if I'm asking different things
during review, but essentailly I'm thinking with you together to figure out
the right approach, and it looks like the problem isn't that trivial to
notice what is right upfront..

So... How about we don't introduce priority at all, but instead this?

  (1) Provide async support for vmstate notifiers

  It means, when an notifier->async is set, vm_state_notify() will create a
  thread, let it run, and move on running all the rest notifiers with the
  same depth, then before moving to the next depth, join() all the async
  notifier threads.  We should likely declare that no BQL is allowed or it
  doesn't make sense doing async at all (and vm_state_notify holds it).

  (2) Merge VFIO's prepare_cb() and cb() into one async notifier

  In the notifier, it needs to do the trick I mentioned while discussing
  with you on v1, roughly:

  [1] https://lore.kernel.org/qemu-devel/ah86Z0r5sMnxwgo-@x1.local/

  There, sem can't work because we don't have the main thread doing SYNC,
  so we need N vfio threads sync itself, start with moving to P2P, all wait
  on vfio_p2p_done_event, then moving to PRECOPY_STOP together.

  With this, we can also drop the prepare_cb() completely from the notifier
  core when doing this, similarly like what this series do, but without
  introducing a new priority concept: just do it in the same notifier with
  the sync trick above [1].

  (3) We need to enable special depth variables similarly as what you
  proposed

  Perhaps starting with throttling qdev_get_dev_tree_depth() to only allow
  returning 1<=depth<1000, then we can reuse anything <=0 and >=1000.  Then
  we should define:

  - IRQ chips, etc. to use -1/-2/... as you suggested

  - VFIO may need to stick with some constant depth to make sure when
    different vfio devices exist at different pci depth they got properly
    ordered, say, all with depth 0 enforced (or -1,-2,... but needs to be
    lower than irq chips)

  - backends (net, audio, etc.) to be 1000

Thanks,

-- 
Peter Xu

