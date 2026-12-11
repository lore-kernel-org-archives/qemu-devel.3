Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DAC606A329
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jons+fBq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc16w-000562-Rf; Fri, 11 Dec 2026 08:56:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hattorij@google.com>)
 id 1xbu5y-0003Wi-Ah
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:27:06 -0500
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <hattorij@google.com>)
 id 1xbu5w-0004gS-GV
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 01:27:06 -0500
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6ba2bd43dd8so4548a12.1
 for <qemu-devel@nongnu.org>; Thu, 10 Dec 2026 22:27:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796970421; cv=none;
 d=google.com; s=arc-20260327;
 b=Uh8f9Y2wdGWsXePhgQQYDAR3Fqgpc0zDmNgKxVg+D5Jl1PG3O63AmdXQxhuERZoJ+z
 70e2+ZqzYGa/X8TAv8Qm9atq/hfSf5a+3CKX55iSHMFco2iBad16Nb/VW5q8ot/QsyYN
 Xr/Dt8J+iKZS2VeNuHPo8I9Sd8PzwQDZeA632rVDlEF3uG5G8+JYSUihE5dZx3N6XRsG
 fEyv4yA0HgJRfeKNhROZtBc25GwQz2xPRcbG+09owWdL/swAU19dilQyiZxjGMXyMtRM
 g4QGQfe9lJHgFo3h7ji1OcIjaHyKAtc5qLAb20u7kYLhTNbY4UJBefCBBRFDOQyXsp15
 1u2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=o6txRzjlLBNHnHycGdeLk3JEYvemJn3r8cCoo3ey4VA=;
 fh=duldPS1KRg4EGunhIn/WTQx8kIJ8qJh/KFWT8MtnXks=;
 b=S3Xl+1Y77qLCyh2QezhqYVik4D/MDwAwJO29n8eqnuPXBRot2+NnqEL43a7I3bML90
 /cqMw6uNb9V1ZTdxjaoYNG0cR5Simp0GrxHttu0auBZlo5U/eNTgClsD3JBJy++o4qOP
 qWQYeoKvoUH3XNcT/wOAzopYO+9UVoFT1YMwSZ10zXHJVLtMA52KTCK0lb+mLeODpvIQ
 XGxJ5YcSHNx4L/ACj6KJtnqfK2dUr9uffSgLDgoiXQeFmzjQGWmTG+8Ufmv+71Mafil1
 b+ZJXQ/NV6apKZxpurRuAyQJaDiJXfhSCTRJ/Ufj5Awvm9v+ljAgmGcGOUIuTTiIhB7s
 sfgA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796970421; x=1797575221; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=o6txRzjlLBNHnHycGdeLk3JEYvemJn3r8cCoo3ey4VA=;
 b=jons+fBqfTV1oQxgLQF6q2uMcBVSEVG3gB8e6dcdd/grfME3f1tbWAqUoyIOQcJxB5
 UeMVr53zm9ejaGRo57jSisVGwtdcC5a1QCgSWfW/akKrsXSaiwueTkgTTu7jpoFkq9kG
 QwAnllSpsCZHEuW3n4N8YxBfrCf8oYVNkfJqw7usp0hP2OqQPbGJToNkQdKn36twIy78
 /tWz3ZJ4LzJPjOYV6yh8vhfY85HBBYg5Isj/QVUsDi4vKChDGbhe0hvyaOxqVulaDx9n
 8bT9e9y/mPnLcwbyNRPLJpLnaCOpr46uW0glCc07PPVRnrQ2qJwJXb4d8N+tiwpO9sfM
 9yLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796970421; x=1797575221;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o6txRzjlLBNHnHycGdeLk3JEYvemJn3r8cCoo3ey4VA=;
 b=1P1piPB1WxdH6dbhYkNxvGh5ajqEwhV0D7ZAm0Rpt1AY61WrWWwmywwYDCKRIwjGhQ
 CdQCzZK/qZ5I+kIuaPvKuLkkcPiKKdti6lDoddF2uZUlWRah0HwqCTFTTJvaPxniHIPg
 2k1QoUSUvd3vyNAzED5pmmh6h84LmFXuDwnJmO7Yd8YiDdrui9nnmeGVIEG4vunsg7gU
 sXUU52GtOCjRcjTvbvX070C35BmAFtA0yBuBczrexLOsto3aUnNN4rJ+/t5Lsmzj6y6h
 GMBZ+A6pBdc+HdfoCR2l2zpHlvmMj0PbFOOm7LKxGfVMC8qi26b1M1YLOUr4U87gRXv4
 HvgA==
X-Forwarded-Encrypted: i=1;
 AL+hErG3cD+1Peg9/7stJQT+TZSE6eAA5BKXXLb1GLxoWg7XmQyFjTShKD82N6bNltO3uZg/IrYbHzAzTxyd@nongnu.org
X-Gm-Message-State: AB4q+uEBsVNwEL6PbYjZw3S8ohwYb93xFEZuAAAR5wBaZzBVt1CzjxbS
 PrOqaE0pXHoaYluB2aWxyG7N1l4KWx2QgSwlwRj2oWIhmkFEoMDcLgRYIBzqZqmD4LWrDnWjJlD
 K6zBkdRTit7bzHnKWtpdQbJgPiRrCCVeFWm6VvDy6
X-Gm-Gg: AZFdTZcwhgUmYLEW40j361EaNqlAKX9DIIQFcjs2amiUAsSQEcwplJ8LPKGMYSBwKsd
 ORqybWihIdYN+VLvUHh14x/0d8H4Sq6xTRIZGY2H8HtNb+I2ha3uogiIH8P/MEhQWAIwr+TgKLz
 P+IKPpJhRcv43es9RCAQk5xuh3dbQ/2lIWLOyrcSc28D0HoDshQ+rMQuwz2kP1GxHPpmNO2XvcN
 GqarC7SMpQD7mIe1713tGBvq2N2VffybpwaeF3ij9XwChjSNGFvubXO29ObqvyPZJ77E/CDr6wg
 +39yTvTooWt8Ra3/dQiygqqboeV1pLUTfh0pAxIeeSp7yKV8PqVIgofTbI0p4/CP+zCz8KzT+Qc
 PqUsOzGhjaHOMsnZ1oxZG5vrghUN2NeKeaEcRn2vpGgR/q9oEc+KDPbDiOlC02FAWbfcb0Xk7Tw
 9rziSlT0HO0BY=
X-Received: by 2002:aa7:cf8f:0:b0:6bc:c273:996b with SMTP id
 4fb4d7f45d1cf-6c2307a98afmr3815a12.31.1796970420858; Thu, 10 Dec 2026
 22:27:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209164510.4145983-1-keiichiw@google.com>
 <20261210203401.GA401640@shajnocz.csb>
In-Reply-To: <20261210203401.GA401640@shajnocz.csb>
From: Joe Hattori <hattorij@google.com>
Date: Fri, 11 Dec 2026 15:26:48 +0900
X-Gm-Features: Aa3M54pww9aZ35rLwi6PKsX8FS-vTF3fC2J8gK_rgL0ha4QH0L1QKxN5nTTJcc0
Message-ID: <CAFD4b0jy3KOe-OTaFTaVJbhH4Jo7iyJ-dDV-2wruEcb5023Ajg@mail.gmail.com>
Subject: Re: [ANNOUNCE] lean-virtio: executable Lean 4 specification for
 VIRTIO 1.4
To: Stefan Hajnoczi <stefanha@redhat.com>
Cc: Keiichi Watanabe <keiichiw@google.com>, virtio-dev@lists.linux.dev, 
 virtualization@lists.linux.dev, qemu-devel@nongnu.org, 
 Jonathan Protzenko <protz@google.com>, Andrew Walbran <qwandor@google.com>,
 Dmitry Torokhov <dtor@google.com>, 
 Will Deacon <will@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>,
 Cornelia Huck <cohuck@redhat.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
 Jason Wang <jasowang@redhat.com>, 
 Anatol Belski <anbelski@linux.microsoft.com>, Dylan Reid <dgreid@gmail.com>, 
 Daniel Verkamp <drv@meta.com>, siddharth.priya@uwaterloo.ca
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=hattorij@google.com; helo=mail-ed1-x52b.google.com
X-Spam_score_int: -177
X-Spam_score: -17.8
X-Spam_bar: -----------------
X-Spam_report: (-17.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.182,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:56:23 -0500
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 5:34=E2=80=AFAM Stefan Hajnoczi <stefanha@redhat.co=
m> wrote:
>
> On Wed, Dec 09, 2026 at 10:45:10AM -0600, Keiichi Watanabe wrote:
> > Hi everyone,
> >
> > We are announcing lean-virtio [1], an open-source, executable Lean 4
> > specification of OASIS VIRTIO 1.4 CS01. It currently covers
> > Split/Packed virtqueues, Modern PCI/MMIO transports, and
> > Console/Entropy devices, and we plan to expand coverage going forward.
> > We also publish a side-by-side HTML viewer [2] mapping the OASIS text
> > to Lean (no Lean installation required):
> >
> > Repo:   https://github.com/google/lean-virtio
> > Viewer: https://google.github.io/lean-virtio/
> >
> > We see three main benefits to this approach:
> >
> > 1. Improving spec clarity and correctness through formalization
> >    Formalizing the OASIS text in Lean surfaced 26 ambiguities,
>
> Does "surfaced" mean they became apparent to the author while writing
> Lean or is there some formalization that detected the missing read
> barrier?

It is a mix of both. Some items became clear while writing the Lean
model, and others came from the formalization itself: failed proofs,
counterexamples, or testing against the executable spec.

The missing read barrier is one of the latter. We modeled the
virtqueue memory ordering under RC11 and tried to prove that the driver
never reads a stale used ring entry or buffer. The proof only goes
through with a driver barrier between reading used idx and reading the
entry, and the spec does not require one. Without it, Lean gives a
concrete execution where the driver sees the new used idx but reads the
old buffer contents [1].

For reference, I sent a patch that adds the requirement [2].

[1] https://github.com/google/lean-virtio/blob/2436f70e7bc29f81b7d1dbba15a5=
162a71c9fdfe/LeanVirtio/Proofs/Virtqueue/Ordering/Split.lean#L259
[2] https://lore.kernel.org/virtio-comment/20261211055004.115165-1-hattorij=
@google.com/

Thanks,
Joe

