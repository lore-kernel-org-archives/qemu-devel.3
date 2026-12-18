Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413C2606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:01:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ec1P9QFM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeaOb-0008BM-KE; Fri, 18 Dec 2026 11:01:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaOX-0008Ap-RO
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:01:22 -0500
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeaOU-0000q7-LV
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 11:01:21 -0500
Received: by mail-yw1-x112c.google.com with SMTP id
 00721157ae682-8b7a47e4595so7688667b3.0
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 08:01:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609674; cv=none;
 d=google.com; s=arc-20260327;
 b=ULWA9KHvIgyduZIE4/LlSy7FLKXSsPU3mDjzwH9Qcz41hYNxXyfsm2C3eNklIGokyp
 wqsFYjEGX2QcPs1ulT+UNFQxHDIbBbCxvpGUY0Aml3lw/vaqN8CIT8g7zSCYUnkTGhSx
 jqgFiFi8NMR9YdwhRE5nFmYVwOHmtydWaGQVxHkk3Sxe8B7jQsWzBCvs74b/jylrkaBW
 BCIjvf85PYcFONPBIzG+DCKoNpDn6C4dKSGFJj/mPwSFJrCLrQfvCo/mK6j9IQQ3uXS7
 Rc0HtnRyLe+2qYoEUfExRtVmdXeDtwgEHnoJyY83+bLnDs3Ez3GAtQ9nN8B4YCCgbWTW
 jzYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Sji4Xa/Qi60D/OwQNMDWT6EnhGqSvE7eFYoFS/5edwg=;
 fh=NW8UOEC74n3b8Pr7Sm7VzLW7Zjz3dnDlm+qM/MtmnCg=;
 b=Ff8oQlu+5MCYNelSlFy1F6nlrnG2kD84noEav/Zj+Y1wPE1SXVvDGyNeHD1/9JhqOv
 h8xWv+5wXQKg+C1W3ykCZjz202GN2cUWynlKiTyMKUby5ZV+H/f9Yw2Vp483fT39BkTN
 ay/fDbSYzHBheSpTlJZQFXNS4gLrqfB0Z2jFl6WtyNS06frh6a1HS5PezgSFAWBgqQCq
 dr3YuaNLgEdWG7IQqoaZVn7yDJxTcc+amLyk02KVoSUqctcJTPr1M/pLmTJ7WObIVnvk
 3WMkt8hmku88+MCBYsDzYmSWCovBd1+un3B3O7F72Lk4ZsY6tvcuGuBThtCiOjtNltr7
 2PoA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797609674; x=1798214474; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Sji4Xa/Qi60D/OwQNMDWT6EnhGqSvE7eFYoFS/5edwg=;
 b=Ec1P9QFMKoTVFrbSHareHOj7f2nkHPsQFuOuofjDJ2zAPzX/3t+RFCfn3oV0GjaCGI
 mSERVzdosn748wmTZYbt/AaKueDLXIGUqQP+sxlCI3SupmFUBEqB1dRjweVRwcmftKMT
 Tt7o1ZxB2ysIi7bjwX2Atqme3yOmrrGrhhXQj+NgdTnlV2x1WH2laUb3hUVFI5RVYEpp
 d+EC1maxFq2b9OckcBUAbvH9fwJ4Hp+YUhEHExDIOJpjxERURvaaNHFWs95k25tLVe+n
 RpfrY2hW85tFVYIQCu//xWmeRVzGcYXfqFiDxGUlWy9YMB2s2g8vINA7+KgVWyinAz1T
 P4bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797609674; x=1798214474;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Sji4Xa/Qi60D/OwQNMDWT6EnhGqSvE7eFYoFS/5edwg=;
 b=a/Qp5Ac+Yv1B5KcRZL1BAXI2DPYs0kx3dNBr058nHnPv31qlv8WcsBtcUG/VrzKVbX
 sFX2OYttvMmgP4gFxdK3aHl5htZoJmJuIvp17bZbFXQXIR9bAT5TKpVCPS8mfrzVuNoO
 clyll3Hmub74bf95PHZmQUMAD8pZDQCt5oqPnpmlTQS0fGEhlQHshQ8u24e+3HRvNMcI
 LTlBBVaaHboSUpvfmOEV5AVTrH1uhlKoEIEMgqsG5/sXCqIGdRwBDuro+j309hI4wq/l
 TiPhj+Muwnt2EwzQGLuqyJv1dGMOrKIz6QggH2wELUd0lkXtxV4zMgGLzdfU3AayW8Br
 wbFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFwFXQq2TD//PFYDLCdZnf3z9g124CrDj8nPOIzF3cIZvb0DC08y17z6Y4Vi6Kdb2xqmeinIWqQm6st@nongnu.org
X-Gm-Message-State: AB4q+uHnoXjccNvGdAIylaTRqSpn5m2W2fH03Rus7eou7Dm3MVfxLAyi
 +MPfGoBqMdn1BwuBCoh+ZEvwVGzgSljh9pIS82A6UUFL2SZD9efdTK3402OldOMqkAe4vcSLPdT
 LzKkks1cpbHizuVeUjWd7rfBQCSMnw4d1bV2YH0TkMw==
X-Gm-Gg: AZFdTZfRp9vBGnahJm6x1HEKmPEm50ESBJ9H6frDfGF89BQoAII7v3JNEWOMFRRoRej
 rQxNiGVU7gn76vUJDFs5MLOFShsVxWhd+9KWqUvJ/GQjAnw7rGOeI12hLXe6os3WrabFc3ooRlH
 Hsg8GixKr4gAZ01FY14HicMZTcjpOm7Y7+RmF8dUqS3NXcaP0bCuODElZE154bHsCrhqv3VyViF
 rdi4CpI+KL5Ogx0JdIwWFRImFhNX5eTHyuHQANEqx2RSWJuuDdKWmTb8RleZOwcNtonWn+ZGGgx
 VnMvGBPA3waK2Rnc9KjxKLZs4M0i05tLkZcsIVLOC56TjFfu1cwJjsWiW71vGVgGS7scF+uXYaj
 m1pPdY8Oye+ZP8eP+IuspICGjMb3ujcQ6JxFxLJ5gBNDzWxyzIM/75T49yHio6H5tkqlIq3Y7kr
 3YA0A8w/m2ZHdW3ZmIHOZ923+YTYVrdkZlgVv+u2d9LQ==
X-Received: by 2002:a05:690c:449:b0:8b3:4b5d:b29e with SMTP id
 00721157ae682-8b8dcdee9e3mr1145537b3.25.1797609674228; Fri, 18 Dec 2026
 08:01:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260911142345.3999518-1-den@openvz.org>
 <20261105172244.2804598-4-den@openvz.org> <871p7evbgn.fsf@suse.de>
In-Reply-To: <871p7evbgn.fsf@suse.de>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 16:01:02 +0000
X-Gm-Features: Aa3M54r6EaPD3xJVd0cSzgezerzDuGxGzSS84s9oL4LPlRdHG-pyxSwSi_bns7I
Message-ID: <CAFEAcA8Np=xB7v+EbQz75ggjOgvBQPRexkQERC45JZAUrxcX2w@mail.gmail.com>
Subject: Re: [PATCH v2 3/6] memory: stop building dispatch trees before the
 machine runs
To: Fabiano Rosas <farosas@suse.de>
Cc: "Denis V. Lunev" <den@openvz.org>, qemu-devel@nongnu.org, 
 Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>, 
 Philippe Mathieu-Daude <philmd@oss.qualcomm.com>,
 "Denis V. Lunev" <den@virtuozzo.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112c;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 at 15:46, Fabiano Rosas <farosas@suse.de> wrote:
>
> "Denis V. Lunev" <den@openvz.org> writes:
>
> > From: Denis V. Lunev <den@openvz.org>
> >
> > Regenerating a flatview spends most of its time building the radix tree
> > used to translate addresses through it, not rendering the view.
> > Nothing translates through a tree until a vCPU runs,
>
> This sounds super reasonable, but it's a tough ask for the reader to
> just take your word for it. For all architectures, all devices, HMP and
> QMP commands, gdbstub, memory listeners, virtio caches, etc. Could you
> provide a (close to) exhaustive list for the commit message? And an
> assert or warning in the code.

As one counterexample:
 arm_cpu_realizefn() -> cpu_reset() -> arm_cpu_reset_hold() ->
 rom_ptr_for_as() -> flatview_translate()

You can make a pretty good argument that this code ought to be
cleaned up to do what it's trying to do more cleanly, but right
now it definitely does do what the commit message says never happens.

At reset the CPU needs to load the initial SP and PC from memory,
so this must happen before the vCPU runs, though it arguably
shouldn't really happen during CPU realize. (Getting rid of the
reset calls in CPU realize functions is one of those "turns out
to be more complicated than you first expect" cleanups.)

> > --- a/migration/savevm.c
> > +++ b/migration/savevm.c
> > @@ -3147,7 +3147,17 @@ int qemu_loadvm_state(QEMUFile *f, Error **errp)
> >
> >      cpu_synchronize_all_pre_loadvm();
> >
> > +    /*
> > +     * A load which follows a run, such as a snapshot, starts with the window
> > +     * already closed. Reopen it: the guest is stopped for the whole load, and
> > +     * vm_prepare_start() closes it again before anything runs.
> > +     */

These comments make very little sense, especially if you haven't read
the doc comment for flatview_dispatch_defer_begin() that also talks
about "windows". Preferably don't get LLMs to write comments.

thanks
-- PMM

