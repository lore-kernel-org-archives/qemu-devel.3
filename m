Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA1C606A686
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=McUiJm7/;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TywIwyMn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd2pN-0005Od-4n; Mon, 14 Dec 2026 04:58:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mcascell@redhat.com>)
 id 1xd2p1-0005Mi-Td
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 04:58:21 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mcascell@redhat.com>)
 id 1xd2ox-0001U5-SC
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 04:58:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797242294;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=mC+HUm7oRyoONis9PmMP+x24XJ6CFZjv0HmevEHy9Eo=;
 b=McUiJm7/DRiFyXrRUXgujBbt541gInQv/6kJfElFvYDSFt6paX/Xdf2xHiu1CUyTKM+bdX
 OwKuoVsKuZH+Vg0uck9eeYcbjIWj2FWG/mufeDE/KUAy/pqj79mBhu98YR+FtzRVZmEzRZ
 y+7S7vR0MP062KLHvGBFZya8/bzo5kc=
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com
 [209.85.167.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-302-6MWvClBuOzSOTifu_z5cIw-1; Mon, 14 Dec 2026 09:58:12 +0000
X-MC-Unique: 6MWvClBuOzSOTifu_z5cIw-1
X-Mimecast-MFC-AGG-ID: 6MWvClBuOzSOTifu_z5cIw_1797242291
Received: by mail-oi1-f200.google.com with SMTP id
 5614622812f47-4b2d1eb484aso3624247b6e.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 01:58:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797242291; cv=none;
 d=google.com; s=arc-20260327;
 b=Fte5bBU2sG3nJwxEg2+NVQaQ3WxaTOMSUqL5Lr0ih5ZojXtBpUmv3g0+lsbLisyaND
 XqTZ0teeYqQ96Omc21luJPtz45Kshftxqg8hHm5Wo6/GoWcp6nxj4NNlkgI1EubltGn0
 0Cc2zekpiZorj9IJHROQVpC/UVxux/cXbr1KgWuwk03FZty25yeViJ315qx+ir0e5JRq
 RQTYbNQhWd9YNoh+2DpYhhjZP/D4h79iunYBukC4qp2xo6pEfcRxWdf/1QirMMrbe38w
 sXeZTI6ZARWoLVUWLgAtEic4mxeh1nptltvj6Cwv+iApm3rmU59UHIRK6z8Mlc50YkV4
 tahw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=mC+HUm7oRyoONis9PmMP+x24XJ6CFZjv0HmevEHy9Eo=;
 fh=vpQi1C0w0PzMkrbyp65VQn36ypiwyWPgtRCayfiiweg=;
 b=jNL8xPp6iiwTALMNagRX5fCzpJvGsoNTWtkrIXD2yGuxC+q5IolrwsHy+p02xM1ihS
 MaC34mHdPbY42Crkqb80QwmO4gyJfdUQRfgGLV9IFrh1yMK4E/e3Uwllms8bzMHdtgeM
 om7y0r3BYbRXohGsQ1r6cRbsgCs1YNYpZUEAG0WHi6ybDY36/qQQCScCBEWDM3+a+JvR
 pDmmODZyTtLACBQBcw2gVuW0lVyasl1nGm3YZIiu7911THYJO0HYF6zHwJ5Bjcen3FP/
 7FGEtU14bcFyYHDB2HLmfw1tEXGw8+5zsaXMOrk6RG7mY6g+3DFeQpeCPPflpOdsPTdF
 Cn0w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797242291; x=1797847091; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mC+HUm7oRyoONis9PmMP+x24XJ6CFZjv0HmevEHy9Eo=;
 b=TywIwyMntURyOZxkKvCO+TUHgnQMgF7Y4wTLfawICB+dRfY8tM5lQNAr5vV1pK/Xs2
 sqdYVL/vTI1czCWWV1/tHT76VPPum4nK0BV3cDP4Uw+BNyz+FewZJW5uFxnVDA+A4Rfz
 mhCaLkL91qnHW4x00j8SRT7yZpIbqih/emM9/+uCy+h83MXkq6HMi7sWSpNA2rsf+BfB
 yqa7CIqIUBiP0k2/wM6LrQgFRs5g5rkgu+jRD3I2He72nQm5rRljescu4IryJLw51ncN
 e0/5nrG/VpsYp2BZe91ZiOJwqC+gsk6Uq8+i+XvhZ+iIiGMtINm+lHldwFtRCBfBGTaX
 oUIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797242291; x=1797847091;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mC+HUm7oRyoONis9PmMP+x24XJ6CFZjv0HmevEHy9Eo=;
 b=K27f51V/qwJCvbxG298PKsgB5ATAd5wQp0d4TL/SraOWiyNJKtmYVDaHnRsnZP0R+8
 qXciv3Q3hyYS51FiWLZ1JUcnWCg6NHXXKoZCIsdRo4EzbvjLwiDuJo+TxL8Ys2b5EHf/
 Db6mfe92lmIjNhQTfvlZZ/AK07ixsR7h8bXzrKOtbPTVakTgc7JTqd+lS2to4WEREIis
 D6TMf8oXOTxliOBdtgDlPoKG67xA1LdCNmeKqAsD3vms3FXE+T4P67+qMd9GkfFwPzR5
 ftr/Y6MP7DFQadyVLnOLySEjdamyz9nHTQmmApfrRc3ltwCvtvXvmZnHnUquQDU/ehmd
 dwhA==
X-Gm-Message-State: APuU4Z9iNzyaqJxCEwmWs/GD3baDNzgxlAcHLgHXTKa6bq1YKRMmarte
 NL7/QARiQ8ZcN7Tz00UxYfr572lbwpLZ2DBB93nq9Lr2D9ASJj7vsJ4zbPRWrgIuWkR9ROiaU+G
 uctFbvz+c7h1kBSZmJQfaVRNZQn4XL1RbzXZctCO06rx6hpsUjHVPVL/FhXIh8DZOj5Gdi6J3pM
 x6Fd3kkQBqItqzZTseSM99FCl8sVv9/UA=
X-Gm-Gg: AZFdTZf316yy2NnCk3bp8dCebDcSOPueRSHPb4E9rzCp4aidm0/QJhutZR7PrFDa8WH
 CuOCuLCrzK8TDOT0qjG+PNxndSmx0erykZlwuBO29oy6xiaa2i5930mbextNGdHkBW1owVu78CN
 Cf/V+BrgD4Mcm5BvSmKxWx7nXc4MjapoFYyFjl6o8vl+mR6IYeCBZ+D7dd
X-Received: by 2002:a05:6808:1b10:b0:539:dfe8:9953 with SMTP id
 5614622812f47-57fedc6283cmr7086334b6e.50.1797242291366; 
 Mon, 14 Dec 2026 01:58:11 -0800 (PST)
X-Received: by 2002:a05:6808:1b10:b0:539:dfe8:9953 with SMTP id
 5614622812f47-57fedc6283cmr7086312b6e.50.1797242290835; Mon, 14 Dec 2026
 01:58:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260416061933.1982-1-arei.gonglei@huawei.com>
 <agGz70Vjs2shvW1T@redhat.com>
In-Reply-To: <agGz70Vjs2shvW1T@redhat.com>
From: Mauro Matteo Cascella <mcascell@redhat.com>
Date: Mon, 14 Dec 2026 10:57:59 +0100
X-Gm-Features: Aa3M54p9ws0ofO3HKzKOGG0PKgtMA5y9tu97FdE1FY5uQ-__KqYl-12Ba-sQxSA
Message-ID: <CAA8xKjUODdyZQNiCi=Bu_sBpSKr7qVsunugdb0pm06eF48Qvtg@mail.gmail.com>
Subject: Re: [PATCH v2] backends/cryptodev-lkcf: fix use-after-free in session
 lifecycle
To: Gonglei <arei.gonglei@huawei.com>
Cc: qemu-devel@nongnu.org, zhenwei.pi@linux.dev, qemu-security@nongnu.org, 
 Buzzy <buzzy0257@gmail.com>,
 =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mcascell@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.264,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01,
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

On Mon, May 11, 2026 at 12:48=E2=80=AFPM Daniel P. Berrang=C3=A9 <berrange@=
redhat.com> wrote:
>
> On Thu, Apr 16, 2026 at 02:19:32PM +0800, Gonglei wrote:
> > The cryptodev-lkcf backend had a race condition where session close
> > could free a session while tasks using that session were still pending
> > in the queue. This leads to use-after-free when the worker thread
> > later accesses the freed session pointer.
> >
> > Add reference counting (in_use) and pending_close flag to ensure:
> > - New operations are rejected when a session is closing
> > - Session close waits for all in-flight tasks to complete
> > - No use-after-free can occur
> >
> > Fixes: CVE-2026-6288
> > Fixes: 39fff6f3e8 ("cryptodev: Add a lkcf-backend for cryptodev")
> > Reported-by: Buzzy <buzzy0257@gmail.com>
> > Signed-off-by: Gonglei <arei.gonglei@huawei.com>
> > Tested-by: Buzzy <buzzy0257@gmail.com>
> > ---
>
> This patch was reviewed quite a while ago, but I don't see it
> merged in git yet, so just wanted to double-check it was
> queued for a future pull request and not lost.

Any updates here? This is still pending AFAICS.

> > Changes:
> >
> > v2:
> >  * moved sess->pending_close checking before @task allocated
> >    in cryptodev_lkcf_operation().
> >
> > ---
> >  backends/cryptodev-lkcf.c | 59 ++++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 58 insertions(+), 1 deletion(-)
> >
> > diff --git a/backends/cryptodev-lkcf.c b/backends/cryptodev-lkcf.c
> > index 40c7bd3c5a..3a93c81372 100644
> > --- a/backends/cryptodev-lkcf.c
> > +++ b/backends/cryptodev-lkcf.c
> > @@ -66,6 +66,9 @@ typedef struct CryptoDevBackendLKCFSession {
> >      size_t keylen;
> >      QCryptoAkCipherKeyType keytype;
> >      QCryptoAkCipherOptions akcipher_opts;
> > +    int in_use;  /* number of tasks currently using this session */
> > +    /* session close requested, waiting for in_use to become 0 */
> > +    bool pending_close;
> >  } CryptoDevBackendLKCFSession;
> >
> >  typedef struct CryptoDevLKCFTask CryptoDevLKCFTask;
> > @@ -428,6 +431,18 @@ out:
> >      if (key_id >=3D 0) {
> >          keyctl_unlink(key_id, KCTL_KEY_RING);
> >      }
> > +
> > +    /*
> > +     * Decrement session in_use counter and signal if session is pendi=
ng close.
> > +     * This allows close_session to proceed after all tasks complete.
> > +     */
> > +    qemu_mutex_lock(&task->lkcf->mutex);
> > +    task->sess->in_use--;
> > +    if (task->sess->pending_close && task->sess->in_use =3D=3D 0) {
> > +        qemu_cond_broadcast(&task->lkcf->cond);
> > +    }
> > +    qemu_mutex_unlock(&task->lkcf->mutex);
> > +
> >      task->status =3D status;
> >
> >      qemu_mutex_lock(&task->lkcf->rsp_mutex);
> > @@ -486,12 +501,32 @@ static int cryptodev_lkcf_operation(
> >          return -VIRTIO_CRYPTO_INVSESS;
> >      }
> >
> > -    sess =3D lkcf->sess[op_info->session_id];
> >      if (algtype !=3D QCRYPTODEV_BACKEND_ALGO_TYPE_ASYM) {
> >          error_report("algtype not supported: %u", algtype);
> >          return -VIRTIO_CRYPTO_NOTSUPP;
> >      }
> >
> > +    /*
> > +     * Check if session is pending close and increment in_use counter
> > +     * atomically under the mutex. This prevents the session from bein=
g
> > +     * freed while a task is pending.
> > +     */
> > +    qemu_mutex_lock(&lkcf->mutex);
> > +    sess =3D lkcf->sess[op_info->session_id];
> > +    if (!sess) {
> > +        qemu_mutex_unlock(&lkcf->mutex);
> > +        error_report("Cannot find a valid session id: %" PRIu64 "",
> > +                     op_info->session_id);
> > +        return -VIRTIO_CRYPTO_INVSESS;
> > +    }
> > +    if (sess->pending_close) {
> > +        qemu_mutex_unlock(&lkcf->mutex);
> > +        error_report("Session %" PRIu64 " is closing", op_info->sessio=
n_id);
> > +        return -VIRTIO_CRYPTO_INVSESS;
> > +    }
> > +    sess->in_use++;
> > +    qemu_mutex_unlock(&lkcf->mutex);
> > +
> >      task =3D g_new0(CryptoDevLKCFTask, 1);
> >      task->op_info =3D op_info;
> >      task->cb =3D op_info->cb;
> > @@ -606,8 +641,30 @@ static int cryptodev_lkcf_close_session(CryptoDevB=
ackend *backend,
> >      CryptoDevBackendLKCFSession *session;
> >
> >      assert(session_id < MAX_SESSIONS && lkcf->sess[session_id]);
> > +
> > +    qemu_mutex_lock(&lkcf->mutex);
> >      session =3D lkcf->sess[session_id];
> > +
> > +    /*
> > +     * Mark session as pending close. New operations using this sessio=
n
> > +     * will be rejected. We hold the mutex until in_use becomes 0 to
> > +     * prevent race conditions.
> > +     */
> > +    session->pending_close =3D true;
> > +
> > +    /*
> > +     * Wait for all in-flight tasks using this session to complete.
> > +     * The worker thread decrements in_use after task execution.
> > +     */
> > +    while (session->in_use > 0) {
> > +        qemu_cond_wait(&lkcf->cond, &lkcf->mutex);
> > +    }
> > +
> > +    /*
> > +     * Now safe to remove session and free resources.
> > +     */
> >      lkcf->sess[session_id] =3D NULL;
> > +    qemu_mutex_unlock(&lkcf->mutex);
> >
> >      g_free(session->key);
> >      g_free(session);
> > --
> > 2.43.0
> >
>
> With regards,
> Daniel
> --
> |: https://berrange.com       ~~        https://hachyderm.io/@berrange :|
> |: https://libvirt.org          ~~          https://entangle-photo.org :|
> |: https://pixelfed.art/berrange   ~~    https://fstop138.berrange.com :|
>

--=20
Mauro Matteo Cascella
Red Hat Product Security

