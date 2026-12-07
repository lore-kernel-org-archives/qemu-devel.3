Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69565606A31D
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=Zt08gqCL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=p6TMZuBs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaRds-0003TT-12; Mon, 07 Dec 2026 00:52:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xaRdn-0003Sl-Uq
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 00:52:00 -0500
Received: from fout-a2-smtp.messagingengine.com ([103.168.172.145])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xaRdl-0005b5-64
 for qemu-devel@nongnu.org; Mon, 07 Dec 2026 00:51:59 -0500
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfout.phl.internal (Postfix) with ESMTP id B275DEC020C
 for <qemu-devel@nongnu.org>; Mon,  7 Dec 2026 00:51:54 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 00:51:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796622714; x=1796709114; bh=7xBdyViXgwl2TfeGFTbOSUEFoTV5uUWt
 YjkJqX06LX8=; b=Zt08gqCLcOaxSqkkCGwA8m4JitYJ66wx3aEeZfwSEip/IRPc
 HbH7DeGek8FxlTZIUFncN+nc3A7uQgyRpxA1AeTqZ2v4JmGUf8DN3G+pyB7h+O+o
 sUFCX6ZyOJivRtInlxioNeiiac2StuAAe4JLx2nX9IMD1FIYhwWLWu0RYfSaH1BY
 LdLau4tCDbJQ+mYTelX7nkQZAiCHMF98xB7rG+vf/dzZLwWZ1ijPO9UvfkAqUSRc
 BRZ8a7iMyt1/ookMq/DZrZi0v2Wnh5bh+DwbuZh6YOktUoy3438BvdTCBPMWhtCX
 mWrFOmsbW1nGQQLufizRMqFYDbK3/UbSFPaOmw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796622714; x=
 1796709114; bh=7xBdyViXgwl2TfeGFTbOSUEFoTV5uUWtYjkJqX06LX8=; b=p
 6TMZuBsqMNkJWwT20tIL2C8MyHJwqEFPAIITYWnrMPRMJFJTM5oVNqFGtHcSYDW3
 6eb9KKndHJooFygUD8myi7Y2K6jZEnF0B4zpTNF8zMJt3/+e6lcB6ait99cyRHfy
 e4GaVkX7XF4tzPIKhxBQhbSnEso+xLpzOzJ+7rZVAOnrBI0fjlfaVK7haZ7ImnvC
 iLStlSKlPlUrnfRiVgTzna/jf/dLJybbxPv/yCd2Nuisi56JaIsFAAU1Ww0tvLYl
 s37Tosc3Mm3JkYyzkPDXXLYXkAdc/HtlI3nQ4bvMH/8ckq7vk8+7JKTGK6R0URzB
 topPzUYIFD28K6tbPT2fQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796622714; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:HCkTmV6KKF78/JX2N0EvIK/NFvg25mc7utRYGBJ1BR2KMfX
 ShVArd+4CGwCD0nfJnLiiqxlBmpPmfEljCnQGRWjzZ9+bKY3oXgq5dsluzUHXyIq
 UrlPDm469MuwxkLbriB+6JcLxzc8UYum21cMqG/CWAV6bfb48915mEEQJKGq+CPD
 6wNNMfwCflE+Zc6CqE8d7Y0gkb/Vqy5JwABq5t5ucBAqnZsdAr7DRSdilXbbFC+W
 DZ3ahKiHZCr/3UNL+TQLejF9yMJUxvJVn+BoODVSXFzXS3SrJSZFGUF1K8f7reZ9
 QLkkSj40MiGtwtOsV6W9Wf4+0eZL/wEyr8XM6FQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:A515zLQaHF88zN0F/iGQDhm+zFUQ4lc/GAVdikZ78XE=:7xBdyViXgwl2TfeGFTbOSUEFoTV5uUWtYjkJqX06LX8=;
X-ME-Sender: <xms:eEkWa-Sq9VJ-TgGhiASpptslNq4-oQgqmZxmQkmZIZpTCRuHh8_UaA>
 <xme:eEkWa5X6BQAx4TWoBd_h_e6iUi3_Ldl-aqXevaMyojhgHjWh4zMRk5EgGyhrOtz_Y
 wT56ZiZMkRJsFs0FcY6sM2UfNSlQo85vbuJ5hqRV55RfOJR1inZCN0>
X-ME-Received: <xmr:eEkWa1YXW61yTMMFSmQ7LKQ8FQjp0kY89mVi_VJMEEI--BpvsNXVMihF_98R8twk2B8fvtwSFxoyEL2FWAId6sSF5UM>
X-ME-Proxy-Cause: dmFkZTEElLLTUM+2aVk4i/f5ykfNERp7d9y7radRK8qf3YMFqOmOKGhaPTPEmm62rD8aSS
 jzxE1kmF1LDhZMvS+9ICLZNEsocOK7Pgvfs2mDHIKJ+UxZRvGiWNOas4X4XbzA2UAAa1+g
 JCGN+dJzL6uueYilPdCmoz46wFtXAbKbSeAUsZ52QNSGQlFcjePRU7ynZTC4aHV9IRCKA9
 h5E5qhBDRVOGpRJ0pxIiwWHPgwLfyWCqylHwrdo8OR5eUo9LwWM+2NgKNwOy5zCQZyyLQJ
 nkiN0sHoMFV8bYhMdrQX+IFv7Xusk2/M9ixNs4OdUnY1wAq3ewG+J7W1es4MNpnUQiBxUp
 Meuy5XnJrUAGFOlUh7O3UienOuhr75tfxY+ArcUVC82NWccA8YjbpnRoobkNCOVpbrEH3t
 J/A5JcfvQ57s8MC75tE9rBX2tjtk8A6IPK46OH1cOxQibGFg6WbXn/tCFjgO1h5u92e/1c
 cw34+lSj3l419khOVUQXo96hsKvgNp/yi9rLTw1BD2jhdbSI5NOdFK8Q+dlRkqQd/4T2PN
 v6k7ho5MzOydXBWffawvbGmnceDiCwefQ6hD7a8Lc4bhFKmbUhbYSPuChxw9xJ3e/ZlqHA
 pd/deLJUlT3tAgCW2Q4KLi0dVjwJUs7QpoxqUJSHR+wcUqdnmt+GbLWY3tdg
X-ME-Proxy: <xmx:eEkWa65xjp3Do4bHkSSxO6zha5SNJ4C4dZaZcTVvzRoOhMem4AtAnw>
 <xmx:eEkWa-zWLDaUb7EqisLvpfLMmKvOjxdkiJVNhnLXY-0tle3x191xCw>
 <xmx:eEkWazrWJfX09MYvBGmWJK0nCuEBGpgYDL_7P88HVsvCqxtf2ibf4A>
 <xmx:eEkWa42QC_m36gjSNlUNGv7X2IWZXH0FedVHHT2dsVhMSSJdNA2zeA>
 <xmx:ekkWa_eYEBZpCjphqpUMc_Ba5kUNnv302phGDQerAIjRyg4XqvcEBVO_>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 00:51:47 -0500 (EST)
Message-ID: <c3b6b057d1ee4b070c36e43b46573749722dccd7.camel@alistair23.me>
Subject: Re: [PATCH 1/4] hw/block/m25p80: fix erase past the end of the
 flash device
From: Alistair <alistair@alistair23.me>
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>, qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, qemu-arm@nongnu.org, kwolf@redhat.com, 
 hreitz@redhat.com, clg@kaod.org, peter.maydell@linaro.org, 
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com, farosas@suse.de, 
 lvivier@redhat.com, pbonzini@redhat.com, bin.meng@processmission.com, 
 tangtao1634@phytium.com.cn, Chao Liu <chao.liu@processmission.com>
Date: Mon, 07 Dec 2026 15:51:44 +1000
In-Reply-To: <2b14e487c5719cb70f78515304293990c0abdccd.1794558546.git.w-yf22@mails.tsinghua.edu.cn>
References: <cover.1794558546.git.w-yf22@mails.tsinghua.edu.cn>
 <2b14e487c5719cb70f78515304293990c0abdccd.1794558546.git.w-yf22@mails.tsinghua.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=103.168.172.145;
 envelope-from=alistair@alistair23.me; helo=fout-a2-smtp.messagingengine.com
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-11-13 at 17:41 +0800, Yifan Wang wrote:
> From: Chao Liu <chao.liu@processmission.com>
>=20
> Erase commands are addressed at the containing erase unit; the flash
> ignores the low address bits, so an erase in the last erase unit of
> the
> device must not extend past the end of the backing store.
>=20
> Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash
> device")
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>

I think this fixes:
https://gitlab.com/qemu-project/qemu/-/work_items/4049

> ---
> =C2=A0hw/block/m25p80.c | 13 +++++++++++++
> =C2=A01 file changed, 13 insertions(+)
>=20
> diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
> index baf798c6b5..2a882c392c 100644
> --- a/hw/block/m25p80.c
> +++ b/hw/block/m25p80.c
> @@ -639,6 +639,19 @@ static void flash_erase(Flash *s, int offset,
> FlashCMD cmd)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 abort();
> =C2=A0=C2=A0=C2=A0=C2=A0 }
> =C2=A0
> +=C2=A0=C2=A0=C2=A0 /*
> +=C2=A0=C2=A0=C2=A0=C2=A0 * The flash ignores the low address bits of era=
se commands and
> erases
> +=C2=A0=C2=A0=C2=A0=C2=A0 * the containing erase unit. Reject requests wh=
ose erase unit
> is not
> +=C2=A0=C2=A0=C2=A0=C2=A0 * entirely within the device.
> +=C2=A0=C2=A0=C2=A0=C2=A0 */
> +=C2=A0=C2=A0=C2=A0 offset &=3D ~(len - 1);
> +=C2=A0=C2=A0=C2=A0 if (offset + len > s->size) {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 qemu_log_mask(LOG_GUEST_ERROR=
,
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "M25P80: erase at 0x=
%x for %u bytes is outside
> the "
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 "device (size 0x%x)\=
n", offset, len, s->size);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return;
> +=C2=A0=C2=A0=C2=A0 }

This isn't the right approach though, see:

https://lists.gnu.org/archive/html/qemu-block/2026-07/msg00293.html

Alistair

> +
> =C2=A0=C2=A0=C2=A0=C2=A0 trace_m25p80_flash_erase(s, offset, len);
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0 if ((s->pi->flags & capa_to_assert) !=3D capa_to=
_assert) {

