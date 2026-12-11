Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1865A606A329
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 12:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=defmacro.it header.i=@defmacro.it header.a=rsa-sha256 header.s=fm1 header.b=vyS2cxLM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=h3xDDJQN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc0DZ-00047u-Qd; Fri, 11 Dec 2026 07:59:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <foss@defmacro.it>) id 1xc0DX-00047K-59
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:59:19 -0500
Received: from fhigh-a8-smtp.messagingengine.com ([103.168.172.159])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <foss@defmacro.it>) id 1xc0DT-0007AC-VA
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 07:59:18 -0500
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 56E2B14001CF
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 07:59:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-10.internal (MEProxy); Fri, 11 Dec 2026 07:59:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=defmacro.it; h=
 cc:cc:content-type:content-type:date:date:from:from:in-reply-to
 :in-reply-to:message-id:mime-version:mime-version:references
 :reply-to:subject:subject:to:to; s=fm1; t=1796993952; x=
 1797080352; bh=3X+BS2UoV8sZbdDDxIKq5ms78d7dojvGxYjB99HecVk=; b=v
 yS2cxLMQNNuSKOvCMdFXI16eMS3IBYR76zWydZ/aBXoTqdHZ8DumXq2T7xelgNbX
 z/vEwn6z/wdACS71eZxSA3Xbwdi+Vthr/PqKKuiElimFwSE4rq7iJDnnYoTSS5YL
 ETSS5KwURNJdyGcHfeekTueE0WMHCZlfNR32vxhvPZ52UCRxpn/HodKk9MTgyEUA
 ZYzC8AXt8JX2Tbd2+yRtJZVqgoSMtCd2WPuHZQ9KGVxVGQ2ZatW3oWWUnWmpTtyZ
 tLiiEel6FZEe+vbINnk4qbGCHe4wjDtDMPYDKYn9FLo+7CqMkNBZ9D86d7Jgest6
 MgS7wNFBjZZX5J+jS6YOQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:content-type:date:date
 :feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:mime-version:references:reply-to
 :subject:subject:to:to:x-me-proxy:x-me-sender:x-me-sender
 :x-sasl-enc; s=fm1; t=1796993952; x=1797080352; bh=3X+BS2UoV8sZb
 dDDxIKq5ms78d7dojvGxYjB99HecVk=; b=h3xDDJQN1wpv4vCp/znkjQ/YmV+Ie
 8xBfkVyE2PQoLgA19M+C7Zmq0u3miAvALNJUqWBXQ3mb3h9+K9J3Fvxe7d0kECzf
 CIksFvGfdrsTU9WVpEfMJN9pj/lZTTA1vWaxTUnTzaxowaR7EzCFHDwSPeU2ZHv3
 VPeKsd2Da8nNorqGI2mxp4H5y4j6EDgie1BBQaONO+BnbRPHO1OzUvZWq9s06Hev
 QP6wEeSLECh7aaTojcmNQmhHqLnGOQiFIGMMPo2dFs8ZGAz4aFnFZEDJ9xvJ1XRY
 hjBUxRXDGF1g1Z/4LxAFe6y0ALkntE7ZfZOto+x7q/upRjd/+FZWGvUKg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=defmacro.it a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796993952; d=defmacro.it;
 mf=PGZvc3NAZGVmbWFjcm8uaXQ+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:Ac8vapnnsXgwRe4b+f6SrJIIltOCR4AUj4iJlURJbltspgE
 MSd21ef0I9nQwfP6gHdw2e5qJYEUwSdeOPEaNqNepBxML205wBQct97TsJ8+DCWE
 ChdwCTJReEVeI76ZiwMtJsynB29P1r6FUA/TO361fQQ+fZUTG0unIAXYH7SwLBOj
 fmHG+6+2dOI93zwBTQIZZkPZjtu//kIy9n1/79NMUAsxhxtPv7Fd2Muz+sjplNPJ
 KaMUauygPXi445VhaLxE4SQ9vdQtFr6aMl4aWf4ACTcOmT8UVwjEqUKmj0CpQZ4E
 u9uUDITqLdOVfHypkXF2PybfpySF5AFNGkhvvEA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
 mime-version,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:+psB3MOYr6HyCIGCZDW8Y20gtQa19nEvqfA829EBTe8=:D4oAwGAeaOJVhHo0FGoT7Je2WyVIkU3B2/LqtRjK0z8=;
X-ME-Sender: <xms:n_Mba8qQHMIDP8R1xps8KmMz1aK7DX05JFcv1-Masc2vS0PEdZ8_kA>
 <xme:n_Mba2Vj6O2xPSZdpoG7JU-buhe6WBClR5Z2h50wppFUNP9pV3g1l0QcWu6ufim1B
 6F5oI2i_Z49BhgmRDsRuv-xdAEeN7WibIAKHfm82vl-8ubQI0fvoYsE>
X-ME-Received: <xmr:n_Mba7BqHpUWsTiYfUOsIi7EeGgxUIixMveUqlzwnJ8p2jzHWgfNkdKds_w-ED2PTnussXxjfL3_gaewDYgcANgEDw>
X-ME-Proxy-Cause: dmFkZTGIHmhJZ2u3Ee7/jHSC9buZb6Su1Fs/tlDxxH7ss1qzW/+n+mXhR4rxerjT0z01F7
 h3pMKFnTkH3wTn5jmcFnL4wTEDdPNnQUwGT0hs0qUkd6HqRveZyncnkeYAj0Xh4AuoCxgd
 0i0XKG2yDdgTRQdoN78RHqfwbzoTYVqzjCGIaBQQj6vZqmxBB0mkH07ZFJAmGmvazZlLQ0
 PouzNVnqyQhDsgZee/Q39zvLXgiNdisIjkI65IALqq4FBSr2hrJoCbuKek0sXCsTPy6uKE
 kGH8izBFx8/vMAiBovBawyLiSICaHDqMzABzTn/fgVhrrZkki/2s3RnCQkkU+97X55ZpJy
 r8hqYstwDpssim0Ww71lug9EV+Xib+RnnPf7JCV1aTP8FVFY8Obqq/aEo2ZiyYOKKTTuuy
 VhA/thAU1M5z7bIPsMfhmWkHKyW59qwD8DFyXCmXQxCWCsOpigSziqOHEF7RvXv2n0IeVq
 0lS1+QmSlgD65auFkqNi5ns4UaXGaNjXkuLwBlS6MYoqTAhslW72I/kAAENfhu6g0lU8q5
 xhhQhM7XxlkCGV42KObwPTVwk4ZN7dNAvePFQsbgZvnV7gDG2eDC/NqjTWBl9jiQQ3NhZ1
 ckItmiujJUZ4wfIxFSTDGuMkrRQZSAeW23myWUVGKf6nJjvmTPQe+OcmHMQg
X-ME-Proxy: <xmx:n_Mba638-q8kthIwzBw3rBT_R6Q6Hb3YUuWhA45sEv_0uoo_ZYQwDg>
 <xmx:n_Mba93S0shGmpDHiX7MxCaoIXMxxAJOIpcrYnTqJgJSE868qjQwYQ>
 <xmx:n_Mba_B0IoQrZaqvKaQ1X-IzKpAPtbp7FvLzC74LBLsYS-HJRB5QvQ>
 <xmx:n_Mba87gAzOYzeAIqDhxaIy3ZqF8SKxqpmHkdxtnPAtkE04Tu2dlcA>
 <xmx:oPMba9jplBKcOroNk_iEULVnpTY_o9LbT5xO-vafmSu0Bwlg1FniRCoX>
Feedback-ID: ic0014905:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 07:59:09 -0500 (EST)
Date: Fri, 11 Dec 2026 12:51:26 +0000
From: Jesper Wendel Devantier <foss@defmacro.it>
To: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Cc: Klaus Jensen <its@irrelevant.dk>, qemu-devel@nongnu.org,
 Keith Busch <kbusch@kernel.org>, qemu-block@nongnu.org,
 Klaus Jensen <k.jensen@samsung.com>
Subject: Re: [PATCH] hw/nvme: fix use-after-free on duplicate dbbuf
 configuration
Message-ID: <20261211135126.0-foss@defmacro.it>
In-Reply-To: <baef72f0-5ecf-400e-addf-7059391ba45c@oss.qualcomm.com>
References: <20261123-fix-4902-v1-1-342b8dc00fef@samsung.com>
 <baef72f0-5ecf-400e-addf-7059391ba45c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0
X-Mailer: neolore
X-OriginalDate: 2026-12-11T13:51:26+01:00
Received-SPF: pass client-ip=103.168.172.159; envelope-from=foss@defmacro.it;
 helo=fhigh-a8-smtp.messagingengine.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, CTE_8BIT_MISMATCH=0.999,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,CTE_8BIT_MISMATCH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Mon, 23 Nov 2026 14:55:20 +0100, Philippe Mathieu-Daudé <philmd@oss.qualcomm.com> wrote:
> On 23/11/26 11:03, Klaus Jensen wrote:
> > From: Klaus Jensen <k.jensen@samsung.com>
> > 
> > nvme_cq_init_notifier and nvme_sq_init_notifier does not consider that
> > the notifiers may already have been initialized. A second Doorbell
> > Buffer Config command will re-initialized the notifiers and leak the
> > previous fds. The leaked fd will remain registered on the doorbell
> > address and may be dispatched on doorbell writes, referencing freed
> > memory.
> > 
> > Make sure the notifiers are not initialized more than once.
> > 
> > Link: https://gitlab.com/qemu-project/qemu/-/work_items/4520
> > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4902
> > Signed-off-by: Klaus Jensen <k.jensen@samsung.com>
> > ---
> >   hw/nvme/ctrl.c | 8 ++++++++
> >   1 file changed, 8 insertions(+)
> > 
> > diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
> > index 5755aad1fa72..7b5f6178dd36 100644
> > --- a/hw/nvme/ctrl.c
> > +++ b/hw/nvme/ctrl.c
> > @@ -4837,6 +4837,10 @@ static int nvme_init_cq_ioeventfd(NvmeCQueue *cq)
> >       uint16_t offset = (cq->cqid << 3) + (1 << 2);
> >       int ret;
> >   
> > +    if (cq->notifier.initialized) {
> > +        return 0;
>
> Simple enough; but avoid poking EventNotifier internals:
>
> --- a/hw/nvme/ctrl.c
> +++ b/hw/nvme/ctrl.c
> @@ static int nvme_init_cq_ioeventfd(NvmeCQueue *cq)
> -    if (cq->notifier.initialized) {
> +    if (event_notifier_initialized(&cq->notifier)) {
>           return 0;
>       }
>
> @@ static int nvme_init_sq_ioeventfd(NvmeSQueue *sq)
> -    if (sq->notifier.initialized) {
> +    if (event_notifier_initialized(&sq->notifier)) {
>           return 0;
>       }
>
> With that:
> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>
> Alternatively guard the registration state that actually causes the
> dangling ioeventfd, checking ioeventfd_enabled at the DBC call sites:
>
> @@ static uint16_t nvme_dbbuf_config(NvmeCtrl *n, const NvmeRequest *req)
> -            if (n->params.ioeventfd && sq->sqid != 0) {
> +            if (n->params.ioeventfd && sq->sqid != 0 &&
> +                !sq->ioeventfd_enabled) {
>                   if (!nvme_init_sq_ioeventfd(sq)) {
>                       sq->ioeventfd_enabled = true;
>                   }
>               }
>
> @@ static uint16_t nvme_dbbuf_config(NvmeCtrl *n, const NvmeRequest *req)
> -            if (n->params.ioeventfd && cq->cqid != 0) {
> +            if (n->params.ioeventfd && cq->cqid != 0 &&
> +                !cq->ioeventfd_enabled) {
>                   if (!nvme_init_cq_ioeventfd(cq)) {
>                       cq->ioeventfd_enabled = true;
>                   }
>               }
>
>
>

Have verified both the issue and the fix.
Replying here because Philippe's adjustment (first suggestion)
seems strictly better.

Reviewed-by: Jesper Wendel Devantier <foss@defmacro.it>
Tested-by: Jesper Wendel Devantier <foss@defmacro.it>


