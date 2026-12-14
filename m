Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AECB0606A697
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=defmacro.it header.i=@defmacro.it header.a=rsa-sha256 header.s=fm1 header.b=siUCKeeg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VEW9+WeM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd4JC-0004au-Bk; Mon, 14 Dec 2026 06:33:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <foss@defmacro.it>) id 1xd4Hx-0004QB-S6
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:32:26 -0500
Received: from fout-a5-smtp.messagingengine.com ([103.168.172.148])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <foss@defmacro.it>) id 1xd4Ht-0002nX-Vn
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 06:32:17 -0500
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfout.phl.internal (Postfix) with ESMTP id 26583EC01E2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 06:32:10 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 06:32:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=defmacro.it; h=
 cc:cc:content-type:content-type:date:date:from:from:in-reply-to
 :in-reply-to:message-id:mime-version:mime-version:references
 :reply-to:subject:subject:to:to; s=fm1; t=1797247930; x=
 1797334330; bh=8PRE4wZb1vCc8ii2NlGOtCSY9elPYhBk8LKFWYsIVGw=; b=s
 iUCKeegLfCXVl54kNAf2yRyuNju5gRVEzN4EuFxXQgIREw0P5FwAUSN0OSVqXX1Z
 +EzPWvZji/HRcuIaQZXGCUtjhDUnd8Fjd89jOi8mTkUdJ6uTbqGjB/6H1rwcGuZN
 U/jwXtHNJm4VnJZTJ5IKOk4SuOtoaw++N+duEAApw01ADSTG0oaqpi5YpbZNkzqU
 ++Uy3kWYx3dC62xeRD2RRrvsB1eiq5TWwurIKuKyhcOMmQI+Z3iK/TKu67H6ziW7
 +F1Tw1gWPBv4Az9izvccco9qQNAouLIBV/NLYbsliYlgtdIxXVT9fqZ0t4Wd3zBI
 R4fyLTUGK1YPkbWV6s8/Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-type:content-type:date:date
 :feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:mime-version:references:reply-to
 :subject:subject:to:to:x-me-proxy:x-me-sender:x-me-sender
 :x-sasl-enc; s=fm1; t=1797247930; x=1797334330; bh=8PRE4wZb1vCc8
 ii2NlGOtCSY9elPYhBk8LKFWYsIVGw=; b=VEW9+WeMRhOCzWfR08oIExVWeFlUK
 Uk0E/PF35eOZJTjj5ScxuCE4z1gZBg31qKnUCD/FQF638V8qRa2vszNFgc1iNVMk
 6AyOwSeH5pLRf/TlDMtAYr8R5TL7JdGOUga4dtG0S6jI0tfpmi9y4goMUz2YdMYl
 Ntt30TAtMcvZHoLOad9o9UsRruSOS6z8FS3oBVHGGwXja8KDFZMqN1Lprk4P60vh
 rzLjRg2s/cZHZkwz4kPTlIBqjuOLwVIV/qGm7qtvzaauJsdkfa86RueA3DCaM9xW
 jFFrbuEbe+80niP7URpfI4MkAiyYcEwDBe3fNeFzYzU+hPPFXX31yI1sQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=defmacro.it a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797247930; d=defmacro.it;
 mf=PGZvc3NAZGVmbWFjcm8uaXQ+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:YU+efgdN9Z+pfHpIj7ZfRLgjEMnplUJPJ03xlXmx3hotW1j
 3HN22ro0RdGgvfln734Ivjo7IS2eTq3VXm8vNVajVUpLvSiopqj4WoZlXV8xpy/7
 GhamUD6VY0BNRorxHfAel+x7hsqNlH/EXPD/HT16raNsq3mZ4LFYC3OhJTaIQpUe
 G3ERASgUD4fZslFR26io9d9vB6fMFI0y94Z52RQ/SXRV3qYSyVwvrShCFuM13K01
 neNg8yYy/FOwyxuXeBgtAcWnhpqxttHBlykJfZ6+whomswYxNWIwOgaiPuKcFwvp
 WV3+NQcMh4DxOQiXil5jHuX8bYt5j5dNl+RhNHQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
 mime-version,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:rO54QcMaeKm4C3LvGRPKWUsljfl2Cbe0oVRBirhobc0=:Cfil2PdQwHkSx/BJub0EZp3KnjmmItjXvRJiFitndcw=;
X-ME-Sender: <xms:udMfa21tOrr6AJJATQ7M5TREgF9Ptu9BB73F-pAnalusuL1sMRZ6Wg>
 <xme:udMfa0jTQn6CnDDxsTtOal4513UCNSB7p35TSQrfrObBX_q4Vq2SAtJYnyGDfXf--
 QgdyP-stWQTSPYptJv7V_mgooP579oEJmUXZ_tNsRYyDAkMbYTK28-6>
X-ME-Received: <xmr:udMfaya5kYoov3p-EmmHZxKi2c7oqbpzvn2Y7TnNzLCImBtJJkXUQy68_ZNGA_go4Q568JOJPt12BluvSQRyWltFng>
X-ME-Proxy-Cause: dmFkZTEntC4Q2+tyGJGLqX8Nb6fRWPJ853yzijYqP1bYpxQnZFpchKd+ETqQB3nDpiYlrW
 hDXAyho/yyiO6WAylrx/jmThpZ39nw79SEOPntYZ30WZM3UErskL6t+aG8KmP5OCu+uzy8
 lGon4Q4aTm9m+QIe56PqSFauG7zPuRLTEKy81yPLUtyn+8nNzlyhRKipEAbFAl5F0Q9DPq
 HaHuVCDwuzsFuDb0FgoQOb+Lk+zG3IpVpNDpBM0hzKnYdnI8r28zazYZZQ32o0IDsf9TlG
 fIqeGCNHyfZ7OhD+ssh692fF2w6wNw05qWVV39REsscE3f053b+AcLySQ/qLuUUlNtcbWF
 oH8nmTit2GrCzBMlwcfRyvuM3st3HLrkBNy/DCoRjqmkRSXFLLfbSqt5+rBr0+55kVEB+R
 Dh5cUbFWNLN7hm2oErWF+9qF8fINELGLAUrh7kXX1s2FzgZj4Esurd4QzFpxZXLwkWVVqb
 GJ1Cvpwvn2m2ChJrU5rkAjkkldPsndA26NOj8ajA/M0+KExs7ITY51Gfc5gDyIJoP5Yt3B
 5zgMC9OWlMaJ+ayzgvSshuSWEPYVYYtBMmPO9AwDDKZWPNdxijXC5A90p1JrXzkSeL53vx
 Uchh2GQcKTNHvJk1xY19jYHTgMEBxia9HYCCLbCHU8/bckpqKk0k6woE7S1Q
X-ME-Proxy: <xmx:udMfa8TfmKrV5cE78lEbqyMXWQ9oUzJPVEnRTc9KBLsk_38bQTgj9w>
 <xmx:udMfa1Tx49_EmcjBh-o8O7Uq7K2V9PL_UcCE8KN88sduYXTF6oKq6Q>
 <xmx:udMfawRj8PVSLH0hZAnl6Pb5We3b76H1QtEHtHaLfi2bvKwQE1lNBg>
 <xmx:udMfa659FaVg85GRxxptgvbUyWkOElKFMXAZ-9qaJk8h_B6wPt_ZCg>
 <xmx:utMfazYDYp9UQP0uv_WwfJFCDyyHGQcR28ao5EE7Zs1e8KxvIFC-yq3m>
Feedback-ID: ic0014905:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 06:32:08 -0500 (EST)
Date: Mon, 14 Dec 2026 11:29:46 +0000
From: Jesper Wendel Devantier <foss@defmacro.it>
To: Klaus Jensen <its@irrelevant.dk>
Cc: qemu-devel@nongnu.org, Keith Busch <kbusch@kernel.org>,
 qemu-block@nongnu.org, Klaus Jensen <k.jensen@samsung.com>
Subject: Re: [PATCH] hw/nvme: fix interleaved transfers through host memory
 buffers
Message-ID: <20261214122946.2-foss@defmacro.it>
In-Reply-To: <20261126-fix-4520-v1-1-ce4dfd39d38f@samsung.com>
References: <20261126-fix-4520-v1-1-ce4dfd39d38f@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0
X-Mailer: neolore
X-OriginalDate: 2026-12-14T12:29:46+01:00
Received-SPF: pass client-ip=103.168.172.148; envelope-from=foss@defmacro.it;
 helo=fout-a5-smtp.messagingengine.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On Thu, 26 Nov 2026 09:11:56 +0100, Klaus Jensen <its@irrelevant.dk> wrote:
> From: Klaus Jensen <k.jensen@samsung.com>
>
> nvme_tx_interleaved is used in the bounce path for interleaved metadata
> (extended LBAs). It does not consider that the scatter list may cover
> host memory instead of guest addresses (for example, CMB mappings). On
> such non-dma transactions the host pointer is fed to nvme_addr_rw, which
> treats it as a guest address. For a controller with a CMB, I/O on an
> extended-LBA namespace with protection information fails with a Data
> Transfer Error or, worse, ends up corrupting guest memory.
>
> Move the data directly for the host memory case as intended.
>
> Link: https://gitlab.com/qemu-project/qemu/-/work_items/4520
> Fixes: bc3a65e99254 ("hw/block/nvme: add metadata support")
> Signed-off-by: Klaus Jensen <k.jensen@samsung.com>
> ---
>  hw/nvme/ctrl.c | 27 ++++++++++++++++-----------
>  1 file changed, 16 insertions(+), 11 deletions(-)
>
> diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
> index 5755aad1fa72..a698b553bab9 100644
> --- a/hw/nvme/ctrl.c
> +++ b/hw/nvme/ctrl.c
> @@ -1315,7 +1315,6 @@ static uint16_t nvme_tx_interleaved(NvmeCtrl *n, NvmeSg *sg, uint8_t *ptr,
>                                      int32_t skip_bytes, int64_t offset,
>                                      NvmeTxDirection dir)
>  {
> -    hwaddr addr;
>      uint32_t trans_len, count = bytes;
>      bool dma = sg->flags & NVME_SG_DMA;
>      int64_t sge_len;
> @@ -1343,19 +1342,25 @@ static uint16_t nvme_tx_interleaved(NvmeCtrl *n, NvmeSg *sg, uint8_t *ptr,
>          trans_len = MIN(trans_len, sge_len - offset);
>  
>          if (dma) {
> -            addr = sg->qsg.sg[sg_idx].base + offset;
> -        } else {
> -            addr = (hwaddr)(uintptr_t)sg->iov.iov[sg_idx].iov_base + offset;
> -        }
> +            hwaddr addr = sg->qsg.sg[sg_idx].base + offset;
>  
> -        if (dir == NVME_TX_DIRECTION_TO_DEVICE) {
> -            ret = nvme_addr_read(n, addr, ptr, trans_len);
> +            if (dir == NVME_TX_DIRECTION_TO_DEVICE) {
> +                ret = nvme_addr_read(n, addr, ptr, trans_len);
> +            } else {
> +                ret = nvme_addr_write(n, addr, ptr, trans_len);
> +            }
> +
> +            if (ret) {
> +                return NVME_DATA_TRAS_ERROR;
> +            }
>          } else {
> -            ret = nvme_addr_write(n, addr, ptr, trans_len);
> -        }
> +            uint8_t *seg = (uint8_t *)sg->iov.iov[sg_idx].iov_base + offset;
>  
> -        if (ret) {
> -            return NVME_DATA_TRAS_ERROR;
> +            if (dir == NVME_TX_DIRECTION_TO_DEVICE) {
> +                memcpy(ptr, seg, trans_len);
> +            } else {
> +                memcpy(seg, ptr, trans_len);
> +            }
>          }
>  
>          ptr += trans_len;
>
> ---
> base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
> change-id: 20261125-fix-4520-92154e6a45c4
>
> Best regards,
> --  
> Klaus Jensen <k.jensen@samsung.com>
>
>
>
Reproduced the issue and verified the patch.

Reviewed-by: Jesper Wendel Devantier <foss@defmacro.it>
Tested-by: Jesper Wendel Devantier <foss@defmacro.it>



