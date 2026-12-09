Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E758606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:05:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=wgxdUZtm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=14SDJLKw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb5B6-0004Xr-HL; Tue, 08 Dec 2026 19:05:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xb5B3-0004XI-O1
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 19:04:58 -0500
Received: from fhigh-a2-smtp.messagingengine.com ([103.168.172.153])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xb5B1-0002Ae-IT
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 19:04:57 -0500
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
 by mailfhigh.phl.internal (Postfix) with ESMTP id 6D99314000F1
 for <qemu-devel@nongnu.org>; Tue,  8 Dec 2026 19:04:54 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-10.internal (MEProxy); Tue, 08 Dec 2026 19:04:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1796774694; x=1796861094; bh=PsDxhJNjiqjLk/G6so/Izm2jLps+eOms
 ocUDmgpCQqk=; b=wgxdUZtms6+n0CEacd8Wwg4HgcqpJ2PbFROzBK/kZjgtD215
 eWZyJghnQowjQyUmV70im35PIJmi0i94jliqTjX+KsGLfyRoCxiog3FUfow3pP1z
 kbuWZYcglPihxbFtOcstaEMZb0H8Lt49rIjPbfmV6PE7aAf+kLZC4HmGOFkqPzqM
 kfj1qCqJEb/2DJCshmqhp7Awb7a0E5Sw72tCg4uT3gqa7F00TjQJ6N5J9ktg5yOt
 q48OCju03w63D0y/RThOJoeYBF1y9o3B8RyxQhmOekEr5PO6TqaoLyw4QlVKPc5X
 Zf1msnWhLaRUpSMOqeLOkADWLm+1lDCIk6LhMg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796774694; x=
 1796861094; bh=PsDxhJNjiqjLk/G6so/Izm2jLps+eOmsocUDmgpCQqk=; b=1
 4SDJLKw3tVXcwJAECRNKo2i8MR11aTRib6hQQL9mlng/yn9pay6RBIsGHkm+S5v+
 mHhb29e8otrMTTvtWvCldQ0XNoCCLRu5/VVUfXPo1MG9Z3T1aAXlQDr9PJxTGL3W
 sbHVJXp/GCSZV3nZ1+O/kiuWG5qTtHZAVxjSvFxbFE64z2cByHbgkIZx4azHt3W7
 e3eOAJ7B5At0BlWfWN8Q5108YNWvYIn+dIXNmYS4JNYE5isnuOZw8TrXmYCJuhR5
 HDEVRflK+POEdBEET6bo5K65eTz9D0bZDcPxdEkorIYIKRFF7YPYcc757lQijKoj
 gz3GVBobSpZuMRpMCWJdA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796774694; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:MH1iOhYI5akCVcD5BK/oiOMh0ID3f2IvRr2lLqcPB71nxx8
 mOWA2WoEYoxLvlGCzko0DTo8lphK/gDt9I6Zt9OusFMuKYBudPW8x4RwEiGdhpeP
 xq8q+XXyfkDGfLKWjeH1p697Odyh1eK/a9QfGok0yQLryz3M7LZ5AQMmLUZjAPmF
 DXiBBz7g507BoftKRPQmSqORHz73cdUaNyybpfsakKw6HlkhyTcaD9rBknhNl5PL
 zHy+v8b9xnOF0DqJ8fVgd/3UzZLYVaYx/EPxnJPLitHW6ECyUX9a7xu5UcfM7sqP
 Kdg4FgHl7rLQvWiicdsAJ7GI5OoVWyVHecycNHg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:DdmiX3EuMdRyIb15JMDazhvK2fcg7exoGuf5S/plbr8=:PsDxhJNjiqjLk/G6so/Izm2jLps+eOmsocUDmgpCQqk=;
X-ME-Sender: <xms:JZsYa8gB9BR8muZH4sQumpmAD36Weo-etiS9k2ZXvG94qrTXQtBT_g>
 <xme:JZsYa_CPx65VqMqB1Jf6F7t3F6FcYqHPKbKDQl7WNGvlSGTCqC-H-V5JGlYv2vpE6
 fVImcDTuHoRF38uEqTttED95lDQG5BkVFogG_DnzVNaBZeLO3oBLQ>
X-ME-Received: <xmr:JZsYa6t3yK8pIFK-fUbhQz9Twmc51iet5tWh8klJeFX-MjiPiclYb51RbojCQHFUj3XrFt94xEvqUb7ZC7VP3U7Wq1g>
X-ME-Proxy-Cause: dmFkZTGNFur1oGUeiBvyq+FXOyLDxBoxc5dHI5aa3Yst1shuqfmC842O6hiUAFLEu+Xitv
 FCiel4pDZ2zemHOZtVEXNQsROcCnuWscCTIu2Lv4lPpPwi/Ug21/MIR13QTXUiD88FBcgS
 0N56mLzUL6scPi7KsAqyiAnNppZwa3fhVWbziFJK1GMUa7cIQKjD+JBZKZQYKOZqks+Fgi
 LyhKX79zI2LPK1PkiMy6qe2Fihueo72acb50oXcCyQ0D+vNw8dIp2kMcLJGNuwFA9ne6uQ
 GFoSp8ynfcepy259uxJt2Pvs97K3AQ9ZB2xpQUCt8ACIsnvc8e7bYiseZKz6Z4o8kmA4GD
 uJgCpst4JRHCC/H+5tgfadWHWaIf9F5jtyPgYeMzzGiOTrWcFOclzVjBz3LbtKcc5sWBR4
 3U0vjd5tt5LrHNcBF7rr3+eEErpWqISZJb5zsFkRENmT/IsiHsTqMejUT6mAAJw/1HdEiB
 wEeczQfWbVHWKuXQDXFiIfBEkW+aw7pvIyPBkayMpEDE/Kuqr4WJZLrzxgWbR4UzdnZ8D4
 uZ2F0NfbApKRPuIfPlEvlq05HvuwgIPVwJfjF6nOuC2m+PB1sLRwV+qJ+mwqGz0ZbyXwna
 KCwDmw3DkeD9cbTjJMlFJemEpF6XGVo13JTFCNVMAyRFrNfTnxWyiBO47BPQ
X-ME-Proxy: <xmx:JZsYa7eTOnB1Wckr0k_RKOOL82ySpRvvw6z4BmEFZ5PMQ8_VUgzJ8g>
 <xmx:JZsYa3-fHsuMztOqe3SYXomiZCltSE74A94HI26Hi7jbCvIRq6sRxA>
 <xmx:JZsYa2TjHV3z2z7nh96iJa6Qz7OOp1DKGyXX3oV6pSzwk0ISk8JLEA>
 <xmx:JZsYa4p-U19i86Tu16u8rz7J6UJYQ3RGdPPtAzCuEsAmTUbxj-MY9A>
 <xmx:JpsYa0RqY0wNFNc4T8dR39W9TEoPtu0bxFMdDZuER3ZoS_MpCAfaXwQK>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 19:04:50 -0500 (EST)
Message-ID: <a05964a0683d287c7f38d9874fbc227614827240.camel@alistair23.me>
Subject: Re: [PATCH 1/2] target/riscv: preserve interrupt-pending state
 under qtest
From: Alistair <alistair@alistair23.me>
To: Zixin Wang <w1355457260@gmail.com>, qemu-devel@nongnu.org
Cc: palmer@dabbelt.com, daniel.barboza@oss.qualcomm.com,
 liwei1518@gmail.com, 	zhiwei_liu@linux.alibaba.com,
 chao.liu@processmission.com, qemu-riscv@nongnu.org
Date: Wed, 09 Dec 2026 10:04:48 +1000
In-Reply-To: <20261123104909.197758-2-w1355457260@gmail.com>
References: <20261123104909.197758-1-w1355457260@gmail.com>
 <20261123104909.197758-2-w1355457260@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=103.168.172.153;
 envelope-from=alistair@alistair23.me; helo=fhigh-a2-smtp.messagingengine.com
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

T24gTW9uLCAyMDI2LTExLTIzIGF0IDEwOjQ5ICswMDAwLCBaaXhpbiBXYW5nIHdyb3RlOgo+IFRo
ZSBxdGVzdCBhY2NlbGVyYXRvciBpcyBuZWl0aGVyIFRDRyBub3IgS1ZNLCBzbyB0aGUgbWlwIHVw
ZGF0ZXMKPiBnYXRlZAo+IGJ5IHRjZ19lbmFibGVkKCkgaW4gY29tbWl0IDZjOTFiNDIzYTlhNCBh
cmUgc2tpcHBlZCBldmVuIHRob3VnaAo+IGRldmljZQo+IG1vZGVscyBzdGlsbCBpbmplY3QgaW50
ZXJydXB0cy7CoCBUcmVhdCBxdGVzdCBsaWtlIFRDRyBmb3IgdGhlCj4gYXJjaGl0ZWN0dXJhbCBw
ZW5kaW5nLXN0YXRlIHVwZGF0ZXMgaW4gVENHLWVuYWJsZWQgYnVpbGRzLCB3aGVyZSB0aGUKPiBx
dGVzdCBjc3IgY29tbWFuZCBpcyBhdmFpbGFibGUuCj4gCj4gVGhlIHVwZGF0ZSBibG9ja3MgYXJl
IGFkZGl0aW9uYWxseSB3cmFwcGVkIGluICNpZmRlZiBDT05GSUdfVENHCj4gYmVjYXVzZQo+IHJp
c2N2X2NwdV91cGRhdGVfbWlwKCkgaXMgb25seSBidWlsdCB3aXRoIFRDRy7CoCBXaXRob3V0IHRo
aXMgZ3VhcmQsCj4gdGhlCj4gcnVudGltZSBxdGVzdF9lbmFibGVkKCkgY2hlY2sga2VlcHMgdGhl
IHJlZmVyZW5jZSBpbiB0aGUgbGluayBhbmQKPiBicmVha3MKPiAtLWRpc2FibGUtdGNnIGJ1aWxk
cy4KPiAKPiBGaXhlczogNmM5MWI0MjNhOWE0ICgidGFyZ2V0L3Jpc2N2OiBnYXRlIHJpc2N2X2Nw
dV91cGRhdGVfbWlwIHdpdGgKPiB0Y2dfZW5hYmxlZCgpIikKPiBSZXNvbHZlczogaHR0cHM6Ly9n
aXRsYWIuY29tL3FlbXUtcHJvamVjdC9xZW11Ly0vaXNzdWVzLzQ5MjkKPiBTaWduZWQtb2ZmLWJ5
OiBaaXhpbiBXYW5nIDx3MTM1NTQ1NzI2MEBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogQWxpc3Rh
aXIgRnJhbmNpcyA8YWxpc3RhaXIuZnJhbmNpc0B3ZGMuY29tPgoKQWxpc3RhaXIKCj4gLS0tCj4g
wqB0YXJnZXQvcmlzY3YvY3B1LmPCoMKgwqDCoMKgwqDCoMKgIHwgMTMgKysrKysrKysrKy0tLQo+
IMKgdGFyZ2V0L3Jpc2N2L3RpbWVfaGVscGVyLmMgfMKgIDUgKysrKy0KPiDCoDIgZmlsZXMgY2hh
bmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEv
dGFyZ2V0L3Jpc2N2L2NwdS5jIGIvdGFyZ2V0L3Jpc2N2L2NwdS5jCj4gaW5kZXggMTVjMjdmNGNl
NC4uYThlYmE5MDcwNCAxMDA2NDQKPiAtLS0gYS90YXJnZXQvcmlzY3YvY3B1LmMKPiArKysgYi90
YXJnZXQvcmlzY3YvY3B1LmMKPiBAQCAtMzksNiArMzksNyBAQAo+IMKgI2luY2x1ZGUgImZwdS9z
b2Z0ZmxvYXQtaGVscGVycy5oIgo+IMKgI2luY2x1ZGUgInN5c3RlbS9kZXZpY2VfdHJlZS5oIgo+
IMKgI2luY2x1ZGUgInN5c3RlbS9rdm0uaCIKPiArI2luY2x1ZGUgInN5c3RlbS9xdGVzdC5oIgo+
IMKgI2luY2x1ZGUgInN5c3RlbS90Y2cuaCIKPiDCoCNpbmNsdWRlICJrdm0va3ZtX3Jpc2N2Lmgi
Cj4gwqAjaW5jbHVkZSAidGNnL3RjZy1jcHUuaCIKPiBAQCAtMTQ1OSwyMCArMTQ2MCwyNCBAQCBz
dGF0aWMgdm9pZCByaXNjdl9jcHVfc2V0X2lycSh2b2lkICpvcGFxdWUsCj4gaW50IGlycSwgaW50
IGxldmVsKQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGt2bV9yaXNjdl9zZXRf
aXJxKGNwdSwgaXJxLCBsZXZlbCk7Cj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIH0KPiDCoAo+
IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGlmICh0Y2dfZW5hYmxlZCgpKSB7Cj4gKyNpZmRlZiBD
T05GSUdfVENHCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqAgaWYgKHRjZ19lbmFibGVkKCkgfHwg
cXRlc3RfZW5hYmxlZCgpKSB7Cj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcmlz
Y3ZfY3B1X3VwZGF0ZV9taXAoZW52LCAxIDw8IGlycSwKPiBCT09MX1RPX01BU0sobGV2ZWwpKTsK
PiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfQo+ICsjZW5kaWYKPiDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCBicmVhazsKPiDCoMKgwqDCoMKgwqDCoMKgIGNhc2UgSVJRX1NfRVhUOgo+IMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBpZiAoa3ZtX2VuYWJsZWQoKSkgewo+IMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgIGt2bV9yaXNjdl9zZXRfaXJxKGNwdSwgaXJxLCBsZXZlbCk7
Cj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIH0KPiDCoAo+IC3CoMKgwqDCoMKgwqDCoMKgwqDC
oMKgIGlmICh0Y2dfZW5hYmxlZCgpKSB7Cj4gKyNpZmRlZiBDT05GSUdfVENHCj4gK8KgwqDCoMKg
wqDCoMKgwqDCoMKgwqAgaWYgKHRjZ19lbmFibGVkKCkgfHwgcXRlc3RfZW5hYmxlZCgpKSB7Cj4g
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZW52LT5leHRlcm5hbF9zZWlwID0gbGV2
ZWw7Cj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcmlzY3ZfY3B1X3VwZGF0ZV9t
aXAoZW52LCAxIDw8IGlycSwKPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBCT09MX1RPX01BU0sobGV2ZWwg
fCBlbnYtCj4gPnNvZnR3YXJlX3NlaXApKTsKPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfQo+
ICsjZW5kaWYKPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgYnJlYWs7Cj4gwqDCoMKgwqDCoMKg
wqDCoCBkZWZhdWx0Ogo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBnX2Fzc2VydF9ub3RfcmVh
Y2hlZCgpOwo+IEBAIC0xNDk4LDExICsxNTAzLDEzIEBAIHN0YXRpYyB2b2lkIHJpc2N2X2NwdV9z
ZXRfaXJxKHZvaWQgKm9wYXF1ZSwKPiBpbnQgaXJxLCBpbnQgbGV2ZWwpCj4gwqDCoMKgwqDCoMKg
wqDCoCBpZiAoa3ZtX2VuYWJsZWQoKSkgewo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBrdm1f
cmlzY3Zfc2V0X2lycShjcHUsIGlycSwgbGV2ZWwpOwo+IMKgwqDCoMKgwqDCoMKgwqAgfQo+IC3C
oMKgwqDCoMKgwqDCoCBpZiAodGNnX2VuYWJsZWQoKSkgewo+ICsjaWZkZWYgQ09ORklHX1RDRwo+
ICvCoMKgwqDCoMKgwqDCoCBpZiAodGNnX2VuYWJsZWQoKSB8fCBxdGVzdF9lbmFibGVkKCkpIHsK
PiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgLyogVXBkYXRlIG1pcC5TR0VJUCBiaXQgKi8KPiDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcmlzY3ZfY3B1X3VwZGF0ZV9taXAoZW52LCBNSVBfU0dF
SVAsCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgIEJPT0xfVE9fTUFTSyghIShlbnYtPmhnZWllICYgZW52LQo+ID5oZ2Vp
cCkpKTsKPiDCoMKgwqDCoMKgwqDCoMKgIH0KPiArI2VuZGlmCj4gwqDCoMKgwqAgfSBlbHNlIHsK
PiDCoMKgwqDCoMKgwqDCoMKgIGdfYXNzZXJ0X25vdF9yZWFjaGVkKCk7Cj4gwqDCoMKgwqAgfQo+
IGRpZmYgLS1naXQgYS90YXJnZXQvcmlzY3YvdGltZV9oZWxwZXIuYyBiL3RhcmdldC9yaXNjdi90
aW1lX2hlbHBlci5jCj4gaW5kZXggMjliYmViYjk2Zi4uNTc5ZTA1ZjdlZSAxMDA2NDQKPiAtLS0g
YS90YXJnZXQvcmlzY3YvdGltZV9oZWxwZXIuYwo+ICsrKyBiL3RhcmdldC9yaXNjdi90aW1lX2hl
bHBlci5jCj4gQEAgLTIzLDYgKzIzLDcgQEAKPiDCoCNpbmNsdWRlICJody9pbnRjL3Jpc2N2X2Fj
bGludC5oIgo+IMKgI2luY2x1ZGUgImt2bS9rdm1fcmlzY3YuaCIKPiDCoCNpbmNsdWRlICJzeXN0
ZW0va3ZtLmgiCj4gKyNpbmNsdWRlICJzeXN0ZW0vcXRlc3QuaCIKPiDCoCNpbmNsdWRlICJzeXN0
ZW0vdGNnLmgiCj4gwqAKPiDCoHN0YXRpYyB2b2lkIHJpc2N2X2FjY2VsX3NldF9pcnEoUklTQ1ZD
UFUgKmNwdSwKPiBAQCAtMzUsMTIgKzM2LDE0IEBAIHN0YXRpYyB2b2lkIHJpc2N2X2FjY2VsX3Nl
dF9pcnEoUklTQ1ZDUFUgKmNwdSwKPiDCoMKgwqDCoMKgwqDCoMKgIGt2bV9yaXNjdl9zZXRfaXJx
KGNwdSwgaXJxLCBsZXZlbCk7Cj4gwqDCoMKgwqAgfQo+IMKgCj4gLcKgwqDCoCBpZiAodGNnX2Vu
YWJsZWQoKSkgewo+ICsjaWZkZWYgQ09ORklHX1RDRwo+ICvCoMKgwqAgaWYgKHRjZ19lbmFibGVk
KCkgfHwgcXRlc3RfZW5hYmxlZCgpKSB7Cj4gwqDCoMKgwqDCoMKgwqDCoCB1aW50NjRfdCBtYXNr
ID0gaXJxX29yX21hc2s7Cj4gwqDCoMKgwqDCoMKgwqDCoCB1aW50NjRfdCB2YWx1ZSA9IGxldmVs
X29yX3ZhbHVlOwo+IMKgCj4gwqDCoMKgwqDCoMKgwqDCoCByaXNjdl9jcHVfdXBkYXRlX21pcCgm
Y3B1LT5lbnYsIG1hc2ssIHZhbHVlKTsKPiDCoMKgwqDCoCB9Cj4gKyNlbmRpZgo+IMKgfQo+IMKg
Cj4gwqBzdGF0aWMgdm9pZCByaXNjdl92c3RpbWVyX2NiKHZvaWQgKm9wYXF1ZSkK

