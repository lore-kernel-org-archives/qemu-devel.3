Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8F9606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 04:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Aoqf3lUq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xePnI-0003P1-I0; Thu, 17 Dec 2026 23:42:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <keiichiw@google.com>)
 id 1xePnG-0003NS-QB
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 23:42:10 -0500
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <keiichiw@google.com>)
 id 1xePnE-0006pd-Gq
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 23:42:10 -0500
Received: by mail-dl1-x1233.google.com with SMTP id
 a92af1059eb24-194d0c31715so4023c88.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 20:42:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797568926; cv=none;
 d=google.com; s=arc-20260327;
 b=bu7218Ld1H/pNEAjltZ0V5hUiEOZTXpydaeYr17wq/7mfYhHWhLH+pxNCZPWLLPPKV
 hrROa6mJ13NPWxpApNBLu3nWQSzxB2xxQ2QdODKzLIq5S19xP/uijF8EnNB8BouqFgFG
 JdgvNwNH45pw2Cey07rJ7FG6fX4aXZPrW9icxE8CIITBBI843NbF13GPX+V8v83zfu2V
 63L9NMV15AZpNt12UxMGsD04qVvKjRcEqozgn3kNVX8XA8mzr1qdrDVU/74QJHdUea4V
 g6vOuYQOBGgvgG5JJ2UKcezsoulyX40sWRsF0iYPYeEHXY/EJhdLp+XgXQN2Q+Ahsro8
 l7mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=tSAgu86qF0rJ6rJR+ZzwuB9sOou60ATowbSfVLTE9sc=;
 fh=ue281D6+n4IAZq+H16TACPTNu/xHzKWDOy3Dz2BSnhE=;
 b=XvCqLeBWOT4BZBJBmQ9S/+rzG9f7vuNnzAIzbUgrUOpbrbiKNd7Bvg/zBhcV184KbL
 Dl3tTIoO0j2JvA3297B5yjCXKlvGxa8ETUl7nLnUbKPLaqZMBPslh+hS5dT6lo+6FE+o
 7dGQ67RlQSGJUNPtIqmdXQNISjVmny3Uq2n1hfu3hH11NMD4QjE0BBgn5y8AhJ40LFqi
 UMUejnNiPqlVk6I5oYtuPbAuZ0M03z7zLbcAxzPO+GCMkrJVJ6mUMyQAunvbgdtyr+6S
 b4tnMoS/ODv67WV5O8k5JSMRCKhYgcpWC0lB1XWwk5lAkodjpK2dQMUIaB6GNl3gYBlR
 HFvg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797568926; x=1798173726; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tSAgu86qF0rJ6rJR+ZzwuB9sOou60ATowbSfVLTE9sc=;
 b=Aoqf3lUqbtqWjkBd55iVKwjhMezojurGXxqCjy5m8eE5qpuJLs+YCTd11Ai6fFAHDp
 XFQbIQjsP0B55r7RRGaXAVfbfS0Dog3ZxGEkz9JKWjaCnSLd5Xw9Wvv62lOlzaCOP+TQ
 /EtZ/mi20bR+Qug/7qvdBmbk1bz6ImRqaIfaJ2vvJmMPrOweU5hXDk4Xe8oCLKOwx2tY
 jBtYbbMgtiU5nFv+FeQyoNfqg5ZF/aDdvjjH4yYep7/HzrcnBHwz/mFVZDFznA/GSUAv
 19eDZrOymiHZLVwE+qeAWM1zJN5efJKlMjTPMfLm6WpEXpjdz1tTyMrc8zfPFQ2aJMHT
 Z8IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797568926; x=1798173726;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tSAgu86qF0rJ6rJR+ZzwuB9sOou60ATowbSfVLTE9sc=;
 b=WpNTwIKxSO3CJQTDwCQgPSa0Q2X1ZSHNQO5hmNNkZs6vEZqChYPbDaZNb7V6xeeHhP
 3TL5f9eKjocXemnoRZHs/FM9OdvxNJrAye/DQ/XziPKQ3yzgPdegutD1qXv7ZlhwFNqQ
 sqd6ksYZrT3C2f08MbFkxz23X8+wNzKXwg1H/WpnysoY7tFTYpAguVgZgORU0+f6DjHg
 PqYkNl7npL/V7BJNaBbePvF2koBuH+kz0pjt82KVi2CkOPerkRW2arfTdrF/9fvlGi5o
 e4nCdI8snCtQ8ucAnl3jjksD0wsJ6U40BPcWVwCjG3C+qttaeGhoxespckng1wBqNVyX
 uxMw==
X-Forwarded-Encrypted: i=1;
 AL+hErHRgeBep7fIqzfIOTTHY6y4e0QrkQuVe/3bi4unbFokgMOSpCygjtukEiHI9SC8/opYvtbFoVSopbgX@nongnu.org
X-Gm-Message-State: AB4q+uG7RGrXB4x4WNq7uNH8Njk7q/ORVtsPvYYg+S1+lPxLvMZTs42L
 R/iqXBPAzepVGQJKurjch5XxY1kWRCbX6KZPPPQTPh4olxtIktVizOwlB3cU9LQ5nenw6qRlEZk
 FaLcFrcj9BMUahaPx6csy6KLDURBmcVRKmRDAAJ/S
X-Gm-Gg: AZFdTZcMNl2ita/vUtpw+Aych7oWrHRoNFELRgX+J7FM2GF6E5S7pjEguY72vnD7Oss
 Z6vCAjyHbxoqbOfF52R7M7L9ZcFXQ8Z0JGKSMubNZJ0RJTI7OhQ7S8R8+XtM3zvWt4iyHNlp4Kf
 h3a1RNI7uCngBp1dB397auR4VWVteJawrLCJNoqPqIUBfjrFL+BUUMtR9D/YaUPOrFZg2BzZ/bF
 sOImprsuY/Qf6rKJAdRbFgWKM4af0yKhdj/inAs5g0up/+nKMxv3UdyBgcC+uTa57lPugcqApNb
 3KgyM4WqmugKjAx2swEraMj9Sl4UXztEsT2MDsfx7GkDvwADjat7telF204rBby32JuMZMqIgpc
 GPga1OH4h2p7i2shbqEk/XectQsDPsVTGGWBsKcLFD7gZ+P63oMyL9+unDE1n0ztNCv6XdkkvBm
 kpTAGvuTJvUNCM2WUHF/04Vkq4sfv7zpOPQfhQTNgfDJa0ONSV00aNXT8FXvYPdiMyMRafT14+0
 ltopsA2pkKczcW+Cgwzusfk/+H01w==
X-Received: by 2002:a05:7022:420:b0:12c:be9:7ce with SMTP id
 a92af1059eb24-1bddbdf84f5mr466046c88.2.1797568924624; Thu, 17 Dec 2026
 20:42:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209164510.4145983-1-keiichiw@google.com>
 <SJ0PR12MB6806F874413EDD3F720FB634DC5D2@SJ0PR12MB6806.namprd12.prod.outlook.com>
In-Reply-To: <SJ0PR12MB6806F874413EDD3F720FB634DC5D2@SJ0PR12MB6806.namprd12.prod.outlook.com>
From: Keiichi Watanabe <keiichiw@google.com>
Date: Fri, 18 Dec 2026 13:41:50 +0900
X-Gm-Features: Aa3M54ppW_02COk7UlsUEoZo1JJbY30RxMy8LiWuh7Jh7VgFHidM9RKXvxYw-7Y
Message-ID: <CANb2CJEZkj5z-hVA3UPyyCY8SiYpWssS5R7=9MSUpn_ednUF5A@mail.gmail.com>
Subject: Re: [ANNOUNCE] lean-virtio: executable Lean 4 specification for
 VIRTIO 1.4
To: Parav Pandit <parav@nvidia.com>
Cc: "virtio-dev@lists.linux.dev" <virtio-dev@lists.linux.dev>, 
 "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>, 
 "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 Joe Hattori <hattorij@google.com>, 
 Jonathan Protzenko <protz@google.com>, Andrew Walbran <qwandor@google.com>,
 Dmitry Torokhov <dtor@google.com>, 
 Will Deacon <will@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>,
 Cornelia Huck <cohuck@redhat.com>, 
 Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
 Jason Wang <jasowang@redhat.com>, 
 Anatol Belski <anbelski@linux.microsoft.com>, Dylan Reid <dgreid@gmail.com>, 
 Daniel Verkamp <drv@meta.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1233;
 envelope-from=keiichiw@google.com; helo=mail-dl1-x1233.google.com
X-Spam_score_int: -175
X-Spam_score: -17.6
X-Spam_bar: -----------------
X-Spam_report: (-17.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Parav,

On Thu, Dec 17, 2026 at 6:42=E2=80=AFPM Parav Pandit <parav@nvidia.com> wro=
te:
>
> Hi Keiichi,
>
> > From: Keiichi Watanabe <keiichiw@google.com>
> > Sent: 09 December 2026 10:15 PM
> >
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
> >    omissions, and spec bugs [3] -- for example, a missing read barrier
> >    in the Split used-ring consumer pseudocode (=C2=A72.7.8.3 / =C2=A72.=
7.14). We
> >    are happy to discuss them here and also plan to upstream
> >    clarification proposals to virtio-comment@. Proving theorems and
> >    witnesses over the formalization further shows that, at the spec
> >    level, the rules are mutually consistent once those issues are
> >    resolved.
> >
> > 2. Formal verification of implementations (WIP)
> >    Using Aeneas [4] to translate Rust to Lean 4, we are verifying both
> >    a guest driver (virtio-drivers [5]) and a VMM (crosvm [6]). Beyond
> >    spec conformance, we aim to prove safety under adversarial peers:
> >    e.g., that a VMM stays safe against a malicious guest (such as
> >    panic-freedom and termination, depending on the VMM and verifier),
> >    as well as driver safety under an untrusted host.
> >
> > 3. Using the spec as an executable oracle
> >    Because the Lean spec is executable, it compiles into a standalone
> >    oracle for differential testing. The repo includes a lightweight C99
> >    trace recorder and offline auditor (with a QEMU walkthrough [7], and
> >    no Lean linkage in the VMM/device under test). While existing
> >    fuzzing mostly targets crashes, this also catches subtler spec
> >    violations. It complements frameworks like virtio-villain [8];
> >    running its in-scope tests against lean-virtio helped cross-validate
> >    both the spec and a few edge-case test assumptions.
> >
> >
> > We have also run preliminary tests against several open-source VMMs and
> > guest drivers. We have started reporting the issues we found and will
> > continue reporting the rest to each project as we go.
> >
> > Feedback is very welcome!
> >
> Indeed, an interesting project for us too.
> The main part missing is device type specification validation, such as fo=
r virtio net, blk, console.
> Any plans to extend the project for those extensions?
> Would it be of your interest to accept contributions of such extension?

Thanks for the interest!

Yes to both.

In the current version, we have already formalized the console and
entropy (rng) devices as starting points. Both specifications are built
on a shared device framework (LeanVirtio/Spec/Device/Framework.lean),
which is designed to be reusable for other device types. Going forward,
we definitely plan to add broader device-type coverage, including widely
used devices such as virtio-blk and virtio-net.

We would also very much welcome external contributions, whether for new
device specifications, device-level conformance checks, or improvements
to the existing layers and tooling. Contribution guidelines and
verification checks are documented in CONTRIBUTING.md on GitHub, and we
are happy to collaborate on the design or review PRs.

Longer term, if this proves useful to the community and the VIRTIO TC,
we would love to explore making it a shared resource officially adopted
alongside the OASIS VIRTIO specification (e.g., as a companion formal
spec or validation reference). As a precedent, WebAssembly officially
adopted SpecTec [1] to maintain a machine-checked formal specification
alongside its prose specification. Likewise, having a machine-checkable
specification for VIRTIO would be valuable for ensuring new device types
and extensions are well-defined, catching ambiguities early, and
validating implementations.

If you have specific device types or spec extensions in mind that you
would be interested in prioritizing or contributing to, we'd love to
hear about them.

Best regards,
Keiichi

[1] https://webassembly.org/news/2025-03-27-spectec/


>
>
> > Best regards,
> > Keiichi Watanabe and Joe Hattori
> >
> > [1] https://github.com/google/lean-virtio
> > [2] https://google.github.io/lean-virtio/
> > [3] https://google.github.io/lean-virtio/?view=3Dambs
> > [4] https://github.com/AeneasVerif/aeneas
> > [5] https://github.com/rcore-os/virtio-drivers
> > [6] https://github.com/google/crosvm
> > [7] https://github.com/google/lean-virtio/blob/main/conformance/auditor=
/QEMU_GUIDE.md
> > [8] https://github.com/weltling/virtio-villain
>

