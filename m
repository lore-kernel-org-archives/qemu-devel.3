Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD72F606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BvEJmj47
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbkqK-0000VX-3Y; Thu, 10 Dec 2026 15:34:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@redhat.com>)
 id 1xbkqC-0000V5-UI
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:34:13 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanha@redhat.com>)
 id 1xbkqA-0007fJ-V9
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 15:34:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796934850;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rc6++e/YJ5I86kkXN9dlm+c58WKi/0p57uMjwuIuIlw=;
 b=BvEJmj47SNCdv4ltLYiY2Ijd+2uUVNy/DkjAVbxBQml12BrXPR8AiFZOU5AS0HDgPe/EUb
 CdDyHQC/pQTdi4tyX/MxYk6SBUC7Ep1hICSH+MzTVw6UOyyyGYW3Vh7M0zcS+6JUJQPG6d
 1F8Ih+XY2Hel4WOzfBh4FypWeBClEPk=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-193-rB-Rx3l-MCusT-xf98uEHw-1; Thu,
 10 Dec 2026 20:34:06 +0000
X-MC-Unique: rB-Rx3l-MCusT-xf98uEHw-1
X-Mimecast-MFC-AGG-ID: rB-Rx3l-MCusT-xf98uEHw_1796934844
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 1B6F3180047A; Thu, 10 Dec 2026 20:34:04 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id F29381956086; Thu, 10 Dec 2026 20:34:02 +0000 (UTC)
Date: Thu, 10 Dec 2026 15:34:01 -0500
From: Stefan Hajnoczi <stefanha@redhat.com>
To: Keiichi Watanabe <keiichiw@google.com>
Cc: virtio-dev@lists.linux.dev, virtualization@lists.linux.dev,
 qemu-devel@nongnu.org, Joe Hattori <hattorij@google.com>,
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
Message-ID: <20261210203401.GA401640@shajnocz.csb>
References: <20261209164510.4145983-1-keiichiw@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209164510.4145983-1-keiichiw@google.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
Received-SPF: pass client-ip=170.10.129.124; envelope-from=stefanha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:45:10AM -0600, Keiichi Watanabe wrote:
> Hi everyone,
> 
> We are announcing lean-virtio [1], an open-source, executable Lean 4
> specification of OASIS VIRTIO 1.4 CS01. It currently covers
> Split/Packed virtqueues, Modern PCI/MMIO transports, and
> Console/Entropy devices, and we plan to expand coverage going forward.
> We also publish a side-by-side HTML viewer [2] mapping the OASIS text
> to Lean (no Lean installation required):
> 
> Repo:   https://github.com/google/lean-virtio
> Viewer: https://google.github.io/lean-virtio/
> 
> We see three main benefits to this approach:
> 
> 1. Improving spec clarity and correctness through formalization
>    Formalizing the OASIS text in Lean surfaced 26 ambiguities,

Does "surfaced" mean they became apparent to the author while writing
Lean or is there some formalization that detected the missing read
barrier?

>    omissions, and spec bugs [3] -- for example, a missing read barrier
>    in the Split used-ring consumer pseudocode (§2.7.8.3 / §2.7.14). We
>    are happy to discuss them here and also plan to upstream
>    clarification proposals to virtio-comment@. Proving theorems and
>    witnesses over the formalization further shows that, at the spec
>    level, the rules are mutually consistent once those issues are
>    resolved.
> 
> 2. Formal verification of implementations (WIP)
>    Using Aeneas [4] to translate Rust to Lean 4, we are verifying both
>    a guest driver (virtio-drivers [5]) and a VMM (crosvm [6]). Beyond
>    spec conformance, we aim to prove safety under adversarial peers:
>    e.g., that a VMM stays safe against a malicious guest (such as
>    panic-freedom and termination, depending on the VMM and verifier),
>    as well as driver safety under an untrusted host.
> 
> 3. Using the spec as an executable oracle
>    Because the Lean spec is executable, it compiles into a standalone
>    oracle for differential testing. The repo includes a lightweight C99
>    trace recorder and offline auditor (with a QEMU walkthrough [7], and
>    no Lean linkage in the VMM/device under test). While existing
>    fuzzing mostly targets crashes, this also catches subtler spec
>    violations. It complements frameworks like virtio-villain [8];
>    running its in-scope tests against lean-virtio helped cross-validate
>    both the spec and a few edge-case test assumptions.
> 
> We have also run preliminary tests against several open-source VMMs and
> guest drivers. We have started reporting the issues we found and will
> continue reporting the rest to each project as we go.
> 
> Feedback is very welcome!

Thanks for sharing this!

Stefan

> Best regards,
> Keiichi Watanabe and Joe Hattori
> 
> [1] https://github.com/google/lean-virtio
> [2] https://google.github.io/lean-virtio/
> [3] https://google.github.io/lean-virtio/?view=ambs
> [4] https://github.com/AeneasVerif/aeneas
> [5] https://github.com/rcore-os/virtio-drivers
> [6] https://github.com/google/crosvm
> [7] https://github.com/google/lean-virtio/blob/main/conformance/auditor/QEMU_GUIDE.md
> [8] https://github.com/weltling/virtio-villain
> 


