Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EA1606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=YsUkCrcZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XblvKsjL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdcp9-0007lR-Ad; Tue, 15 Dec 2026 19:24:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdcp7-0007kd-8Z
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:24:49 -0500
Received: from fhigh-b8-smtp.messagingengine.com ([202.12.124.159])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdcp4-00015o-Pi
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:24:48 -0500
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 51F167A0111
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 19:24:45 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 19:24:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797380684; x=1797467084; bh=ILufkMZJjw8c7qA6zkFKC4R6stSsmCxE
 +H8P7czol08=; b=YsUkCrcZfp0NLxt4F8ysZm1YZnNOdKgkWRqK8soqLYsbHDjY
 WUnh293q753d2+5TzinnDIn8ydQgub5EgrKqauaQqfQVVXz0/PEfGBZqWrxC/m/4
 kcJkORhSVX7bS1Dv3d/7m2forC13jpP2jyuabSWcpmzHeUt7iMxG2iYgrf9URd+4
 1Os5G6t25xpS3XKNcRZrVKlQQ5B/0vx5KonYgqAeo1KnA7Fh61oRgq3UPj7U3yOS
 Ar1GDsk11GcT1qT4JEKjdK+mHePvUWmlSyYE7vtNt45hEyF+67dA8+6ZL6uTLdpi
 L0PoWQtc2+ynWFTXVibN+2zU/d7DmySHgtQ4Cw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797380684; x=
 1797467084; bh=ILufkMZJjw8c7qA6zkFKC4R6stSsmCxE+H8P7czol08=; b=X
 blvKsjLixXfuKmqHNk/iqU3XAbl+O5o1UA7euQ6LOvTuWn5hjIMm7wLiBMValnxF
 Q9/lvzTQTSnHfWLtRx/Q52O9wN4AZAJgimQKjz7PQJyJCSWI8IzXGuERm/spL17Z
 /Aw5V+BIcC/kK7f1kmzeZmJtQPMYe68Rq6topaJ5/JBQWqIUW5UPyDgrBH5by2/9
 PT0khnoASsMWFdv2Fz/2eew4W7gr5rA2S72ma6SdQ5ny1d9+9BDS/zipl5h9/oub
 NoLRM0vO72afvJ+GYTan9zjyloiByaUPsLNjRDuyfqb8tM8aTzM6c++EC/4v91MS
 xCtQGrK+zBEIfO/8/fK7w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797380684; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:Jc7S+d/qp8x9nfzMI72D9L3zZSUTiOqX8U3/QjAyhC5rGhM
 4QhbER14aFza+9Ff1bVC/aIng5CaO0EBMnpIIr/xbIN+31WKOo2Ndf3+pz8JikYC
 +2Tgde6Ay/uP1iFS2yexpX1h0GRL9plFIrrpvkAc7ACYXPrCApokUf3x5s2o9BDD
 lS89u69i3ZSnCSycczu3NY8n/9EANbbLe0m8r32qKIupOTJP6apvlA17dYXBAZZg
 pW6JyDe6MEP3zPRlkaIFGiqR3UT7Q37BDHBz1NkDq+9lMEu56Ay0bx9TpcsTw+u3
 Y/KjsF81fJpYZhatnDYA1zo0gKLlMnY1JGdLSEQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:DK0FHkQADk/TIM6WM9/us/sYI10yuY3vp6yY6/+KNKQ=:ILufkMZJjw8c7qA6zkFKC4R6stSsmCxE+H8P7czol08=;
X-ME-Sender: <xms:TNoha9VL2hlbSArYo8NECO_emb7_lbQ4pJSzSWwXbizC_VLCvc7lWQ>
 <xme:TNoha2gBbMQnCPx3prlSea-G9k67ZurZw9oicX3h5pRu3NsfDnKzsCZlwbyAw1kpk
 C67TszzQrDub3IJqiHfee74T9lq13HAaiIwb59o9CVh8uAKsLYDyVAy>
X-ME-Received: <xmr:TNoha09RWX3qYyNgQKqzPKh3XSwaf6gitLugAoPriNH7A6Vr2oFG6uenRvxecqmSY40NkWO6Y67EMoxAZUE3BYXaOGs>
X-ME-Proxy-Cause: dmFkZTEE/ZRjqDFt8WZuKWUIRods04QyN/na5kjeudOb0iwEk85ya5OFgHOhts2zz45ptz
 nmNw67o/SQ4IPYRYEWSh3+y+xt+RvW0vwcbNIGjJwYe+NZfjejHV24t63y9La635StJNtu
 rnQWqpA5uPNp50sEljJRQF0v59Yl6sQ9zI6jNbzPDl2PmzrIP3cEjOwTcn5zdF0jggxyG3
 1EtF+FB7MQcF3gkA47IJA301wuxvfsLFMimNBdAXBvWxoV76ES0GVK3m19ISQF12+dhgS/
 HMw5BXxGHc/naCnSW2k3NSFz4WskwkCXJcSqVbLeGBJQn09f9H0O1I6pUE7fkmcdI1p2hd
 pL8EEnbW1g88eFUSpt3rmCpg9YqdyJJYvAlnJfPrFpArFpQegzixJvltgHxCbZJHO8vKbn
 VnNctb1p5gPpCRpmDdCr6TlgOYsfGgQqyxk6uZlpKfqdrpP7coc100gnkw3LwR9bRCFjsP
 SUXiNGa9DkSBrEIhh7N9yANPgkSjiNvdtPK8E/4Sdo/ygpgrlaR61tm+Dhq1ISaitgIO9t
 fE9ckipqtasy5TfIaMLRwA9I6Ri4iPAq/iUSQH9w8tQnAtjnmdUKBqcC0k3q8xs08t3hgB
 pM0YH91v7y/U7jB0Ng/7TTgRpj3La7g8HO4V7rANJwjs9+BP7aLBer/Xuvww
X-ME-Proxy: <xmx:TNohawbaWQxnkx23cBQSbT6-3VQAlz9pKJl4m7KVDaAyfZ4EReaUPA>
 <xmx:TNohaz2TbnZkxvmdtMGT3qmLzv6KPsmuKFdVtuNVv_85RD8vm1iuTA>
 <xmx:TNoha7buhkv_GwDg_jPeVmRKmyqvyChhFKgf0EIPARRkr0NcvGUAFA>
 <xmx:TNoha7L2KK2wngxwO_da8O7jOXaFZdEyq7jnByLXHDFrylJ_oE-zdA>
 <xmx:TNoha5bE8RLWebESePpnwJTs2ez5As8ATMgWO8aroiueq6Cu-R9_Kt_7>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 19:24:42 -0500 (EST)
Message-ID: <e85694318f6700cc695bc676f2cf458f892b4330.camel@alistair23.me>
Subject: Re: [PATCH 10/13] hw/net/cadence_gem: Disallow DMA transfers to IO
 memory
From: Alistair <alistair@alistair23.me>
To: Thomas Huth <thuth@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>,  Jason Wang <jasowangio@gmail.com>, "Edgar E.
 Iglesias" <edgar.iglesias@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Date: Wed, 16 Dec 2026 10:24:38 +1000
In-Reply-To: <20261215131924.618737-11-thuth@redhat.com>
References: <20261215131924.618737-1-thuth@redhat.com>
 <20261215131924.618737-11-thuth@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.159;
 envelope-from=alistair@alistair23.me; helo=fhigh-b8-smtp.messagingengine.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTE1IGF0IDE0OjE5ICswMTAwLCBUaG9tYXMgSHV0aCB3cm90ZToKPiBU
aGVyZSBpcyBubyBjb21wZWxsaW5nIHJlYXNvbiB0aGF0IGEgTklDIGxpa2UgdGhlIGNhZGVuY2Vf
Z2VtIGNhbgo+IGRvIERNQSB0cmFuc2ZlcnMgaW50byB0aGUgSU8gbWVtb3J5IG9mIGl0c2VsZiBv
ciBvdGhlciBkZXZpY2VzLCBzbwo+IGxpbWl0IGl0cyB0cmFuc2ZlcnMgdG8gcGxhaW4gbWVtb3J5
IG5vdy4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBUaG9tYXMgSHV0aCA8dGh1dGhAcmVkaGF0LmNvbT4K
CkFja2VkLWJ5OiBBbGlzdGFpciBGcmFuY2lzIDxhbGlzdGFpci5mcmFuY2lzQHdkYy5jb20+CgpB
bGlzdGFpcgoKPiAtLS0KPiDCoGh3L25ldC9jYWRlbmNlX2dlbS5jIHwgMTYgKysrKysrKystLS0t
LS0tLQo+IMKgMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMoLSkK
PiAKPiBkaWZmIC0tZ2l0IGEvaHcvbmV0L2NhZGVuY2VfZ2VtLmMgYi9ody9uZXQvY2FkZW5jZV9n
ZW0uYwo+IGluZGV4IDc0NTZmMGUxOGU3Li45ZWJiNjc1Yzk1NSAxMDA2NDQKPiAtLS0gYS9ody9u
ZXQvY2FkZW5jZV9nZW0uYwo+ICsrKyBiL2h3L25ldC9jYWRlbmNlX2dlbS5jCj4gQEAgLTEwNTMs
NyArMTA1Myw3IEBAIHN0YXRpYyB2b2lkIGdlbV9nZXRfcnhfZGVzYyhDYWRlbmNlR0VNU3RhdGUg
KnMsCj4gaW50IHEpCj4gwqDCoMKgwqAgREJfUFJJTlQoInJlYWQgZGVzY3JpcHRvciAweCUiIEhX
QUREUl9QUkl4ICJcbiIsIGRlc2NfYWRkcik7Cj4gwqAKPiDCoMKgwqDCoCAvKiByZWFkIGN1cnJl
bnQgZGVzY3JpcHRvciAqLwo+IC3CoMKgwqAgYWRkcmVzc19zcGFjZV9yZWFkKCZzLT5kbWFfYXMs
IGRlc2NfYWRkciwKPiBNRU1UWEFUVFJTX1VOU1BFQ0lGSUVELAo+ICvCoMKgwqAgYWRkcmVzc19z
cGFjZV9yZWFkKCZzLT5kbWFfYXMsIGRlc2NfYWRkciwgTUVNVFhBVFRSU19SQU1fT05MWSwKPiDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHMtPnJ4X2Rlc2Nb
cV0sCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBzaXpl
b2YodWludDMyX3QpICogZ2VtX2dldF9kZXNjX2xlbihzLAo+IHRydWUpKTsKPiDCoAo+IEBAIC0x
MTgwLDcgKzExODAsNyBAQCBzdGF0aWMgc3NpemVfdCBnZW1fcmVjZWl2ZShOZXRDbGllbnRTdGF0
ZSAqbmMsCj4gY29uc3QgdWludDhfdCAqYnVmLCBzaXplX3Qgc2l6ZSkKPiDCoMKgwqDCoMKgwqDC
oMKgIC8qIENvcHkgcGFja2V0IGRhdGEgdG8gZW11bGF0ZWQgRE1BIGJ1ZmZlciAqLwo+IMKgwqDC
oMKgwqDCoMKgwqAgYWRkcmVzc19zcGFjZV93cml0ZSgmcy0+ZG1hX2FzLCByeF9kZXNjX2dldF9i
dWZmZXIocywgcy0KPiA+cnhfZGVzY1txXSkgKwo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoAo+IHJ4YnVm
X29mZnNldCwKPiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgIE1FTVRYQVRUUlNfVU5TUEVDSUZJRUQsIHJ4YnVmX3B0ciwKPiArwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIE1FTVRYQVRUUlNf
UkFNX09OTFksIHJ4YnVmX3B0ciwKPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBNSU4oYnl0ZXNfdG9fY29weSwgcnhidWZzaXplKSk7Cj4g
wqDCoMKgwqDCoMKgwqDCoCByeGJ1Zl9wdHIgKz0gTUlOKGJ5dGVzX3RvX2NvcHksIHJ4YnVmc2l6
ZSk7Cj4gwqDCoMKgwqDCoMKgwqDCoCBieXRlc190b19jb3B5IC09IE1JTihieXRlc190b19jb3B5
LCByeGJ1ZnNpemUpOwo+IEBAIC0xMjE4LDcgKzEyMTgsNyBAQCBzdGF0aWMgc3NpemVfdCBnZW1f
cmVjZWl2ZShOZXRDbGllbnRTdGF0ZSAqbmMsCj4gY29uc3QgdWludDhfdCAqYnVmLCBzaXplX3Qg
c2l6ZSkKPiDCoAo+IMKgwqDCoMKgwqDCoMKgwqAgLyogRGVzY3JpcHRvciB3cml0ZS1iYWNrLsKg
ICovCj4gwqDCoMKgwqDCoMKgwqDCoCBkZXNjX2FkZHIgPSBnZW1fZ2V0X3J4X2Rlc2NfYWRkcihz
LCBxKTsKPiAtwqDCoMKgwqDCoMKgwqAgYWRkcmVzc19zcGFjZV93cml0ZSgmcy0+ZG1hX2FzLCBk
ZXNjX2FkZHIsCj4gTUVNVFhBVFRSU19VTlNQRUNJRklFRCwKPiArwqDCoMKgwqDCoMKgwqAgYWRk
cmVzc19zcGFjZV93cml0ZSgmcy0+ZG1hX2FzLCBkZXNjX2FkZHIsCj4gTUVNVFhBVFRSU19SQU1f
T05MWSwKPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoCBzLT5yeF9kZXNjW3FdLAo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHNpemVvZih1aW50MzJfdCkgKiBnZW1fZ2V0X2Rlc2Nf
bGVuKHMsCj4gdHJ1ZSkpOwo+IMKgCj4gQEAgLTEzMjQsNyArMTMyNCw3IEBAIHN0YXRpYyB2b2lk
IGdlbV90cmFuc21pdChDYWRlbmNlR0VNU3RhdGUgKnMpCj4gwqAKPiDCoMKgwqDCoMKgwqDCoMKg
IERCX1BSSU5UKCJyZWFkIGRlc2NyaXB0b3IgMHglIiBIV0FERFJfUFJJeCAiXG4iLAo+IHBhY2tl
dF9kZXNjX2FkZHIpOwo+IMKgwqDCoMKgwqDCoMKgwqAgYWRkcmVzc19zcGFjZV9yZWFkKCZzLT5k
bWFfYXMsIHBhY2tldF9kZXNjX2FkZHIsCj4gLcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgTUVNVFhBVFRSU19VTlNQRUNJRklFRCwgZGVzYywKPiAr
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBNRU1U
WEFUVFJTX1JBTV9PTkxZLCBkZXNjLAo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBzaXplb2YodWludDMyX3QpICogZ2VtX2dldF9kZXNjX2xl
bihzLAo+IGZhbHNlKSk7Cj4gwqDCoMKgwqDCoMKgwqDCoCAvKiBIYW5kbGUgYWxsIGRlc2NyaXB0
b3JzIG93bmVkIGJ5IGhhcmR3YXJlICovCj4gwqDCoMKgwqDCoMKgwqDCoCB3aGlsZSAodHhfZGVz
Y19nZXRfdXNlZChkZXNjKSA9PSAwKSB7Cj4gQEAgLTEzNTksNyArMTM1OSw3IEBAIHN0YXRpYyB2
b2lkIGdlbV90cmFuc21pdChDYWRlbmNlR0VNU3RhdGUgKnMpCj4gwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqAgKiBjb250aWcgYnVmZmVyLgo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICov
Cj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGFkZHJlc3Nfc3BhY2VfcmVhZCgmcy0+ZG1hX2Fz
LCB0eF9kZXNjX2dldF9idWZmZXIocywKPiBkZXNjKSwKPiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIE1FTVRYQVRUUlNfVU5TUEVD
SUZJRUQsCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoCBNRU1UWEFUVFJTX1JBTV9PTkxZLAo+IMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHAsIHR4X2Rlc2NfZ2V0
X2xlbmd0aChkZXNjKSk7Cj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHAgKz0gdHhfZGVzY19n
ZXRfbGVuZ3RoKGRlc2MpOwo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB0b3RhbF9ieXRlcyAr
PSB0eF9kZXNjX2dldF9sZW5ndGgoZGVzYyk7Cj4gQEAgLTEzNzMsMTEgKzEzNzMsMTEgQEAgc3Rh
dGljIHZvaWQgZ2VtX3RyYW5zbWl0KENhZGVuY2VHRU1TdGF0ZSAqcykKPiDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgICogdGhlIHByb2Nlc3Nvci4KPiDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgICovCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAg
YWRkcmVzc19zcGFjZV9yZWFkKCZzLT5kbWFfYXMsIGRlc2NfYWRkciwKPiAtwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAg
TUVNVFhBVFRSU19VTlNQRUNJRklFRCwKPiBkZXNjX2ZpcnN0LAo+ICvCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBNRU1U
WEFUVFJTX1JBTV9PTkxZLCBkZXNjX2ZpcnN0LAo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgc2l6ZW9mKGRlc2Nf
Zmlyc3QpKTsKPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB0eF9kZXNjX3NldF91
c2VkKGRlc2NfZmlyc3QpOwo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGFkZHJl
c3Nfc3BhY2Vfd3JpdGUoJnMtPmRtYV9hcywgZGVzY19hZGRyLAo+IC3CoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIE1F
TVRYQVRUUlNfVU5TUEVDSUZJRUQsCj4gZGVzY19maXJzdCwKPiArwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBNRU1U
WEFUVFJTX1JBTV9PTkxZLCBkZXNjX2ZpcnN0LAo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBzaXplb2YoZGVz
Y19maXJzdCkpOwo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIC8qIEFkdmFuY2Ug
dGhlIGhhcmR3YXJlIGN1cnJlbnQgZGVzY3JpcHRvciBwYXN0IHRoaXMKPiBwYWNrZXQgKi8KPiDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBpZiAodHhfZGVzY19nZXRfd3JhcChkZXNj
KSkgewo+IEBAIC0xNDMxLDcgKzE0MzEsNyBAQCBzdGF0aWMgdm9pZCBnZW1fdHJhbnNtaXQoQ2Fk
ZW5jZUdFTVN0YXRlICpzKQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB9Cj4gwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgIERCX1BSSU5UKCJyZWFkIGRlc2NyaXB0b3IgMHglIiBIV0FERFJfUFJJ
eCAiXG4iLAo+IHBhY2tldF9kZXNjX2FkZHIpOwo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBh
ZGRyZXNzX3NwYWNlX3JlYWQoJnMtPmRtYV9hcywgcGFja2V0X2Rlc2NfYWRkciwKPiAtwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIE1F
TVRYQVRUUlNfVU5TUEVDSUZJRUQsIGRlc2MsCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBNRU1UWEFUVFJTX1JBTV9PTkxZLCBk
ZXNjLAo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgIHNpemVvZih1aW50MzJfdCkgKgo+IGdlbV9nZXRfZGVzY19sZW4ocywgZmFs
c2UpKTsKPiDCoMKgwqDCoMKgwqDCoMKgIH0KPiDCoAo=

