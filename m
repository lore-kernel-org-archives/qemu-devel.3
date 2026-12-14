Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB22606A339
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:36:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eNmasRLe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd86F-0000tV-E1; Mon, 14 Dec 2026 10:36:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@redhat.com>)
 id 1xd869-0000sx-LQ
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:36:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@redhat.com>)
 id 1xd867-000483-1F
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 10:36:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797262577;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tqlfzroL4xwb5VoAXpRn+DDLBaOatEKBcolVFbtxkNw=;
 b=eNmasRLeuQNe6IwnvlOy3Mssikm1IIM5u6pHswfvrkz8GPao+tMFUgOjcDmRtbz9w536gO
 HVQrOlHUKK/uFFnSGOy3QDUzjxrSk+5pHJqW1yvnCg/gkHpW75tdaYbEYJbtMVpZPjGzrd
 iQSuD8bgCZTSJUYV72L+eSEwInYoSOc=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-644-iFpOCaHpOdqLgAIGJ2z0gA-1; Mon,
 14 Dec 2026 15:36:12 +0000
X-MC-Unique: iFpOCaHpOdqLgAIGJ2z0gA-1
X-Mimecast-MFC-AGG-ID: iFpOCaHpOdqLgAIGJ2z0gA_1797262570
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 8D005180049F; Mon, 14 Dec 2026 15:36:09 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5DCB3180047A; Mon, 14 Dec 2026 15:36:08 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:36:07 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Joe Hattori <hattorij@google.com>
Cc: Keiichi Watanabe <keiichiw@google.com>, virtio-dev@lists.linux.dev,
 virtualization@lists.linux.dev, qemu-devel@nongnu.org,
 Jonathan Protzenko <protz@google.com>, Andrew Walbran <qwandor@google.com>,
 Dmitry Torokhov <dtor@google.com>, Will Deacon <will@kernel.org>,
 "Michael S. Tsirkin" <mst@redhat.com>, Cornelia Huck <cohuck@redhat.com>,
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
 Jason Wang <jasowang@redhat.com>,
 Anatol Belski <anbelski@linux.microsoft.com>,
 Dylan Reid <dgreid@gmail.com>, Daniel Verkamp <drv@meta.com>,
 siddharth.priya@uwaterloo.ca
Subject: Re: [ANNOUNCE] lean-virtio: executable Lean 4 specification for
 VIRTIO 1.4
Message-ID: <20261214153607.GB904158@shajnocz.csb>
References: <20261209164510.4145983-1-keiichiw@google.com>
 <20261210203401.GA401640@shajnocz.csb>
 <CAFD4b0jy3KOe-OTaFTaVJbhH4Jo7iyJ-dDV-2wruEcb5023Ajg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAFD4b0jy3KOe-OTaFTaVJbhH4Jo7iyJ-dDV-2wruEcb5023Ajg@mail.gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
Received-SPF: pass client-ip=170.10.133.124; envelope-from=stefanha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.583,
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 03:26:48PM +0900, Joe Hattori wrote:
> On Fri, Dec 11, 2026 at 5:34 AM Stefan Hajnoczi <stefanha@redhat.com> wrote:
> >
> > On Wed, Dec 09, 2026 at 10:45:10AM -0600, Keiichi Watanabe wrote:
> > > Hi everyone,
> > >
> > > We are announcing lean-virtio [1], an open-source, executable Lean 4
> > > specification of OASIS VIRTIO 1.4 CS01. It currently covers
> > > Split/Packed virtqueues, Modern PCI/MMIO transports, and
> > > Console/Entropy devices, and we plan to expand coverage going forward.
> > > We also publish a side-by-side HTML viewer [2] mapping the OASIS text
> > > to Lean (no Lean installation required):
> > >
> > > Repo:   https://github.com/google/lean-virtio
> > > Viewer: https://google.github.io/lean-virtio/
> > >
> > > We see three main benefits to this approach:
> > >
> > > 1. Improving spec clarity and correctness through formalization
> > >    Formalizing the OASIS text in Lean surfaced 26 ambiguities,
> >
> > Does "surfaced" mean they became apparent to the author while writing
> > Lean or is there some formalization that detected the missing read
> > barrier?
> 
> It is a mix of both. Some items became clear while writing the Lean
> model, and others came from the formalization itself: failed proofs,
> counterexamples, or testing against the executable spec.
> 
> The missing read barrier is one of the latter. We modeled the
> virtqueue memory ordering under RC11 and tried to prove that the driver
> never reads a stale used ring entry or buffer. The proof only goes
> through with a driver barrier between reading used idx and reading the
> entry, and the spec does not require one. Without it, Lean gives a
> concrete execution where the driver sees the new used idx but reads the
> old buffer contents [1].
> 
> For reference, I sent a patch that adds the requirement [2].
> 
> [1] https://github.com/google/lean-virtio/blob/2436f70e7bc29f81b7d1dbba15a5162a71c9fdfe/LeanVirtio/Proofs/Virtqueue/Ordering/Split.lean#L259
> [2] https://lore.kernel.org/virtio-comment/20261211055004.115165-1-hattorij@google.com/

Nice, that's an interesting result for verification because it's easy to
miss memory ordering issues!

Stefan


