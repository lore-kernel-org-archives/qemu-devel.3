Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48FE606A31A
	for <qemu-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RIW1cKDz;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gPNTEjZT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfgIG-0007GN-Sm; Mon, 21 Dec 2026 11:31:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xfgHe-0007Bh-Op
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 11:30:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xfgHb-0007Oa-Kr
 for qemu-devel@nongnu.org; Mon, 21 Dec 2026 11:30:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797870641;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=IHwgpCzT+x4HR7NNZrlVemZzBMYkcDrY+tWCajunQug=;
 b=RIW1cKDzw1HvEWARF5lcP3CeXjY+G493Y0VitTRLK1/p2QeWN1LH52DW3i7G/wmSwfaJ64
 bwmBVHfBo2RqpXUXF+srbgMvY3d8nRMhKSSOhk1lkH2fsQvbm1qeOrbpyEAE63i3DqRK+d
 3FuQml7fuskIXqVWft06ojSsJT2AUJM=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-130-XUsHiYCCMqiA6uiFJ53FtQ-1; Mon, 21 Dec 2026 16:30:39 +0000
X-MC-Unique: XUsHiYCCMqiA6uiFJ53FtQ-1
X-Mimecast-MFC-AGG-ID: XUsHiYCCMqiA6uiFJ53FtQ_1797870639
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-92135a58c91so118337316d6.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 08:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797870639; x=1798475439; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IHwgpCzT+x4HR7NNZrlVemZzBMYkcDrY+tWCajunQug=;
 b=gPNTEjZT94MD3n1JECKLQaDjhjvXH+7ocv0NJ9pyCwyepB+UOAJJKauNJihMiHshkq
 OfbSoYQnij8Fnk9zzgIHWCcpuZJXmX31uqYzBeJpRFugG/e5l2/lHvWn5+EY9VouzZ7d
 wy9n4blKGzp6aJKYJS8N5aqjhvVlYDNrWeBzg8o0BE70Ojf6C+4aeACRq4ESjOHyk2A+
 FcH8uNZdbts5fq/koik7Y3/Y5fj/bTL1F5xXm48XkL6fNrYXnsoubrTRh9pbwbm9CvT3
 oYMQ+/Xnpa3p4WxxQ0bE9IGQYSb07STHMr0BUMqkReYpLJO6bXYhoQK2yVG6yvKbQedJ
 4L6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797870639; x=1798475439;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IHwgpCzT+x4HR7NNZrlVemZzBMYkcDrY+tWCajunQug=;
 b=bBfF/Bnw/dHfZ7HAJRD9UV4yrB2hnoAtfRrbd+22zhKRVorwsUag3SdROgaPcekrGB
 vE2iPVN58lDQMRqA+SX7eZyMC/T0afbVlN2QLqBuoX0CF04nFfJVHrVMBxaIKCVrXjCM
 WCdnERe5nM006vWBWTGjqLPztxw9BKyEMEVvCsZOZ5dpp8hnl32cPZCMgsSw/bBblfva
 B5j43W5AEgH0ehR4Rie1hSy46gyGXORw0/Aw0XIa6Gvp+aLCaRs+8glkTP4EC47y3Nxy
 +AAXvEzQHuELD3dEyfS8PDZFLmelPTvX6WPtD8gWJ4btsko8a6/Utno3i3uDnzEUX2/R
 KXYA==
X-Forwarded-Encrypted: i=1;
 AL+hErHguUySMadXve8xiv++LMABM0T1hJ954KnHF1DcuRRvYo6Chg6iCVom0XF0/8Io6RABuVLMgsP484Rk@nongnu.org
X-Gm-Message-State: AB4q+uEmQ0ezoTecux3yB7BNeD3Q6kQZtBqfZOI7209JXSpDT8ekwDOq
 2Xhuoas8HYqsuDtqI8DqB0x5sdtDhPgblo9zP0Zh1YZeKKp4s1xOqDs4oOJMkkZdswtolZIRBpl
 b1+oO7L9+Ck8OJhjKOIWg4cmV8E7/NucA4P5H7oahswS7nE/6uMGtIbVautE6fOLa
X-Gm-Gg: AZFdTZdmeGPTbdvRsCj3KeHVEwl5wlRDkzw11unvR+jifNQxyghC5ClP85t/ZJC6huD
 5WNJVRkFYz4HjNiVXwAkTElMAsLTnCF3eQqDq9xdeFV86XAnqD0CboN4sboymEKoqPME0zC5ali
 qfDanLqRONgi4B0DHs6on/77H0SYugGoTn68MlodD96yQCbmRhRWy93gub72e97v2oPEE3r5kGV
 H6PMkKvta9COW557MNYtf3xMGRD+9I73nTSl7v9klgHEuxCPHoKvaXGWIakdCf3ZlIoJjFcEfXJ
 4XLGUbcWz4+kiZZeyxwukEUJSCehIPvNMjpFEC2BKnpcZlbRt9F+4d9HbTvZY+eUDn9KOxi6FgQ
 j9wK6bhC8IYccxr6YMkQv5H5+mZGert2Z9vHxOgmfe3YsiNfx3iytTEo=
X-Received: by 2002:a05:6214:3197:b0:924:9a11:5e1a with SMTP id
 6a1803df08f44-9249a115ecbmr24915546d6.5.1797870638860; 
 Mon, 21 Dec 2026 08:30:38 -0800 (PST)
X-Received: by 2002:a05:622a:40d:b0:536:691f:b7a7 with SMTP id
 d75a77b69052e-5606c4685damr138811621cf.29.1797870627680; 
 Mon, 21 Dec 2026 08:30:27 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9247dfd3d7fsm47572176d6.2.2026.12.21.08.30.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:30:27 -0800 (PST)
Date: Mon, 21 Dec 2026 11:30:25 -0500
From: Peter Xu <peterx@redhat.com>
To: "Zhijian Li (Fujitsu)" <lizhijian@fujitsu.com>
Cc: Dmitrii Omelchenko <dmitrii.omelchenko@cloud.ionos.com>,
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 "farosas@suse.de" <farosas@suse.de>,
 "jinpu.wang@cloud.ionos.com" <jinpu.wang@cloud.ionos.com>,
 "yanfei.xu@bytedance.com" <yanfei.xu@bytedance.com>
Subject: Re: [RFC PATCH RESEND 00/13] migration/rdma: producer/consumer send
 path
Message-ID: <aylUIeyedL964wh6@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261110150247.193208-1-dmitrii.omelchenko@cloud.ionos.com>
 <b4a682c3-ba7b-4c6e-83d1-a72f49d6168a@fujitsu.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <b4a682c3-ba7b-4c6e-83d1-a72f49d6168a@fujitsu.com>
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -36
X-Spam_score: -3.7
X-Spam_bar: ---
X-Spam_report: (-3.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.9,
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 11, 2026 at 03:46:45AM +0000, Zhijian Li (Fujitsu) wrote:
> Dmitrii,
> 
> 
> With the help of GPT-5.6 Luna, I have reviewed this series.
> 
> 
> Overall, this is a well-motivated and useful series.
> 
> The producer/consumer split addresses a real limitation in the current RDMA
> migration path: dirty-page scanning, RDMA posting, registration, and
> completion polling are currently serialized in the migration thread. Moving
> QP ownership and CQ processing to a dedicated consumer thread should allow
> dirty-page scanning and RDMA transmission to overlap.
> 
> The wire protocol compatibility is also handled appropriately. In
> particular, batched registration is capability-negotiated, and the source
> falls back to one registration request per chunk when communicating with an
> older destination. The ring barriers preserve ordering for RAM-round flushes,
> control-channel messages, registration stops, and final cleanup.
> 
> I tested the complete series on its declared base. The QEMU build and
> git diff --check passed, and both existing RDMA precopy tests passed:
> 
>    /x86_64/migration/precopy/rdma/plain
>    /x86_64/migration/precopy/rdma/plain/ipv6
> 
> I also locally exercised injected errors during the migration.
> The source QEMU remained QMP-responsive after injected migration failures,
> and the migration failure and cancellation paths completed as expected.
> 
> - consumer write failure;
> - registration failure;
> - producer backpressure with a full ring;
> - cancellation while a barrier was delayed;
> - repeated error/cleanup iterations;
> - ring and barrier sequence counters crossing UINT_MAX.
> 
> The overall design and performance motivation look good to me.
> 
> For the whole series
> 
> Acked-by: Li Zhijian <lizhijian@fujitsu.com>
> 
> However, with the help of GPT-5.6 Luna, I found one concurrency issue in
> patch 4/13 that should be addressed before the series is merged. Other than
> that, the series is definitely moving in the right direction.

Thanks for taking a look, Zhijian. Two very high level questions I have.

Firstly, RDMA migration is odd fixes only, this one isn't fix and obviously
not odd either.  I want to understand if we should update this entry at
some point.

Second question, especially if answer to previous question is yes: what is
the relationship between this work and multifd?  AFAIU, it solves similar
problem that multifd solves.  I apologize if my understanding isn't
accurate; I didn't really read into it.

RDMA migration already splits some code path out of the migration core many
ways; we kept those hooks only for RDMA.  Are we going to do more in the
future, so that RDMA forks more things, and QEMU maintains two pieces of
more things?

Thanks,

-- 
Peter Xu

