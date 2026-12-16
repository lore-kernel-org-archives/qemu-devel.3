Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C77B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=WDFg/IWR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JlkYpZCM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdctJ-0001Ur-Ig; Tue, 15 Dec 2026 19:29:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdctH-0001TA-6o
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:29:07 -0500
Received: from fout-b5-smtp.messagingengine.com ([202.12.124.148])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdctF-0003hl-72
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:29:06 -0500
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfout.stl.internal (Postfix) with ESMTP id A04E91D0010A
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 19:29:03 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 19:29:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797380943; x=1797467343; bh=8FkYtkdrjSPFEQBDkqKnJq3VuBBY1ULL
 Pj6FPxmzTRk=; b=WDFg/IWRTFsrbljlKodLsSKwuwqqpsQCHYJsswj0TyM1dxzi
 wAJ3hR3DS7Tqz2uGFyp2PGTgafipdVMR2GJq7ppwHNgET2g+JmLersEgUFKQT2Ul
 Mvlvhe12foTniFDPCEmt+11KiHhUIrckNIDDf/V42qyur2Tc2sYecPKV1JVLtTWZ
 UjgSAu1CdYIXgp2OSHPto95H54x5NjuO8aOn1Z6N8PUIq2moHv1Gd+CQae3KQhJd
 n1WQv/z9NSnYJnXoUc1orVvd3kGax5eKMFm7YT8w6CBCH8F0HkuwHK77zzZV019R
 4OsrWaAGHrkXgB3OeSNp0vcj0uqXwqSgEY3qMQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797380943; x=
 1797467343; bh=8FkYtkdrjSPFEQBDkqKnJq3VuBBY1ULLPj6FPxmzTRk=; b=J
 lkYpZCMjez8vHx+bpeMc/2NiLBAXfBNAmdHMIYuFbzpvZVe0miP47NqYQbLUalsr
 C6Xjzb57pNtF7B/YiMFJ8zX2aDw9+hO1B1Lhad7pBXdrmBlmDqwJy/O/26DvAm6C
 hhrzd5koKSmIaY0Kzp0IQymfwWRyoN9/FiYRcWKxrIeDXQ9Oi+xFLAQmqqYnN8z4
 6y1NsZvCoJj67SfJMPmJFbSrEhBY7ovuyP6kyCOGBzBqKB/xyJnk7b/3qy9sfZ3V
 2Po6jARvmWGpsiWgyfQca+5VR2DxkLw50ybZT2pFdjzRcfNymWicd+Es1pGgt1nq
 uO+Ni+1W1Hdpc077E90+g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797380943; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:CcuuJX97ZEb5i6kbEoCcuvbq/cYzoCH/ztMXtI63d266fdH
 3oQV6rwhZAZ4uLMtfF53QTa6935h+3NuefXlYrB+ZiVPwwwazmal7VbPGUg4IxbR
 DI/+yJMlSgN9eEpXjgKNsFyZCZRpN1KI+N8Rp6rSSKw/n13PRtWe5jQLF4dMApzf
 JfaKuD1gpMimRBzoqTdwWO8E61mzLgMex9WL8CLLtqn+X7396YkXK2LDI7I2a3W2
 flHXwo1GFcwOkYXc9YaYAC8NYEDToqruRZarfR856OXzrNRiiOaDKGWDZD/PrCWT
 8qWdt+Z4WGsRhahxODiUY9Yf0btu27LXgu86ETQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:90odpVGT12Ato46faLRkfKqEfZnakuKJfeJYlUPXz38=:8FkYtkdrjSPFEQBDkqKnJq3VuBBY1ULLPj6FPxmzTRk=;
X-ME-Sender: <xms:Ttsha9u3hq3l9R0CMV05OCQxucAvt5cXZZdL8zy0o40fRRFkAYiuTg>
 <xme:Ttsha7a_-2CdRIGNSA_Hzy2NOo9SJLRdZgQJDNo0uexbXIzgeMgrVeD1HLurwYaVH
 x53iRtt5onSRylrj1JCFt33zN2rP8vuYvV0JuCoL_6Js-yoRppJ5u3C>
X-ME-Received: <xmr:Ttsha1BUtoo1R4xKiVKz9_ZlIRgJzFawAO4lUP7tS6wiwEcD-YZ83JXrsUSKKZBtvevSGq0KIn83cvIkU-lUMo_hJwE>
X-ME-Proxy-Cause: dmFkZTGS7goz5BQHhp2jFi0g3BRL9silRoGvBf1j01iXoozPF3yWm+BxAyzpLx5KToB4NB
 P8LkKrTXJk2dR/SVj94pXTbi6jIsRhymkzYzaSMKRd147Dgu3QhoswIgiVCqVPI/EaOjZ2
 gKUiR0KS3WAlFVuOVXl0wL1z31l+fET3GNFZH1bnypfP9fS3JuOGyG/S+m1wqOoW6T5vGj
 kQJ0EhI6GraMQgjFuV37croYj1Jn+OI2ARbc16x8U1rYmadYSosTNgEUg2vTb77RvU57tk
 CzoduDa9lvSCUH5lElvCF5F2gKXwFODdEIsPeiZpIjJ3CjUYUgo03XKRZH/JFq/jY4b5Pz
 Q+mTpMnKbA+ouO808L/StBSbpA4YkMPaJVzXKllMT7Zx/a3GUqzDbC05XOuKq5IolxPFWK
 X9f/vjwf/Ev5d0pFSM1P4MxpHxnEMvn2jXGeVROgItWA6j2O6Ww5/3kryXVB1WX6SDSN8T
 Ak/CSqNB0FO7VvrSd7zDgSwZ+LlhQdCVA41UZ8C4gbQXiSPs35mITn/78bxntLOFvnJhbF
 4g3/uKgCY5BG/p4wrb5zOGYDTy7mcOI51K4A6fLPRFiZ63wOLQ7tJ+Fwj8HUpR9n5/cyPc
 cCwQDqDTOlxUsXfdIj9kc/0dpjV7KAwwc1frMieX9wc3rRFgk9zaA4NitbMA
X-ME-Proxy: <xmx:Ttshaz98wwrBOhYWFS6PA5Sfkg-cJ5TIHIHcb5DFq8TKCHTpbTCBLw>
 <xmx:TtshaxR99ys6AMozrc3RDIapVzrduFhHz_z1zp87hXBzMifTHpvbrA>
 <xmx:Ttsha3Ug_DA8x64kN1J-tvXcIwYarolsKEok422Peu27m8ktPRuZCQ>
 <xmx:Ttsha7QoBTbLmi8Dnf6D5Vs1DkbG78MfptddpXN0UZlBqlM9Rldopg>
 <xmx:T9sha4RHdIMGeBdEryBaLJ5nsd-n9e4Rkyo1djqOK0PTIJkbFRhdnEfK>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 19:28:59 -0500 (EST)
Message-ID: <e3135678d95536ff57160899697f1874a8661d05.camel@alistair23.me>
Subject: Re: [PATCH v2] target/riscv: fix WPRI handling in mhpmevent CSRs
From: Alistair <alistair@alistair23.me>
To: Dmitry Kokorev <domestos48@mail.ru>, qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, chao.liu@processmission.com, 
 daniel.barboza@oss.qualcomm.com, liwei1518@gmail.com, palmer@dabbelt.com, 
 qemu-riscv@nongnu.org, zhiwei_liu@linux.alibaba.com
Date: Wed, 16 Dec 2026 10:28:57 +1000
In-Reply-To: <20261111200924.49157-1-domestos48@mail.ru>
References: <20261111200924.49157-1-domestos48@mail.ru>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=202.12.124.148;
 envelope-from=alistair@alistair23.me; helo=fout-b5-smtp.messagingengine.com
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

T24gV2VkLCAyMDI2LTExLTExIGF0IDIzOjA5ICswMzAwLCBEbWl0cnkgS29rb3JldiB2aWEgcWVt
dSBkZXZlbG9wbWVudAp3cm90ZToKPiBXcml0ZXMgdG8gdGhlIG1ocG1ldmVudCBDU1JzIGNhbiBj
dXJyZW50bHkgbW9kaWZ5IHRoZQo+IHJlc2VydmVkIFdQUkkgYml0cyA1Nzo1Ni4gRml4IHRoaXMg
YnkgaWdub3Jpbmcgd3JpdGVzIHRvCj4gdGhlc2UgYml0cyB3aGVuIHdyaXRpbmcgdG8gdGhlIG1o
cG1ldmVudCBDU1JzIHRocm91Z2ggYm90aAo+IGRpcmVjdCBhbmQgaW5kaXJlY3QgQ1NSIGFjY2Vz
cyBwYXRocy4KPiAKPiBSZXNvbHZlczogaHR0cHM6Ly9naXRsYWIuY29tL3FlbXUtcHJvamVjdC9x
ZW11Ly0vd29ya19pdGVtcy80NzIyCj4gU3VnZ2VzdGVkLWJ5OiBBbGlzdGFpciBGcmFuY2lzIDxh
bGlzdGFpci5mcmFuY2lzQHdkYy5jb20+Cj4gU2lnbmVkLW9mZi1ieTogRG1pdHJ5IEtva29yZXYg
PGRvbWVzdG9zNDhAbWFpbC5ydT4KClJldmlld2VkLWJ5OiBBbGlzdGFpciBGcmFuY2lzIDxhbGlz
dGFpci5mcmFuY2lzQHdkYy5jb20+CgpBbGlzdGFpcgoKPiAKPiAtLS0KPiB2MjoKPiAtIERyb3Ag
ZXhwbGljaXQgcHJlc2VydmF0aW9uIG9mIG1ocG1ldmVudCBXUFJJIGJpdHMuCj4gCj4gwqB0YXJn
ZXQvcmlzY3YvY3B1X2JpdHMuaCB8IDIgKysKPiDCoHRhcmdldC9yaXNjdi90Y2cvY3NyLmPCoCB8
IDkgKysrKysrLS0tCj4gwqAyIGZpbGVzIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgMyBkZWxl
dGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvdGFyZ2V0L3Jpc2N2L2NwdV9iaXRzLmggYi90YXJn
ZXQvcmlzY3YvY3B1X2JpdHMuaAo+IGluZGV4IDM1Nzk3ODlhMWYuLjNkZjllYTRlYzMgMTAwNjQ0
Cj4gLS0tIGEvdGFyZ2V0L3Jpc2N2L2NwdV9iaXRzLmgKPiArKysgYi90YXJnZXQvcmlzY3YvY3B1
X2JpdHMuaAo+IEBAIC0xMTYxLDYgKzExNjEsOCBAQCB0eXBlZGVmIGVudW0gQ1RSVHlwZSB7Cj4g
wqAjZGVmaW5lIE1IUE1FVkVOVEhfQklUX1ZTSU5IwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oCBCSVQoMjcpCj4gwqAjZGVmaW5lIE1IUE1FVkVOVF9CSVRfVlVJTkjCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqAgQklUX1VMTCg1OCkKPiDCoCNkZWZpbmUgTUhQTUVWRU5USF9CSVRfVlVJ
TkjCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIEJJVCgyNikKPiArI2RlZmluZSBNSFBNRVZF
TlRfV1BSScKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgKEJJVF9VTEwo
NTcpIHwKPiBCSVRfVUxMKDU2KSkKPiArI2RlZmluZSBNSFBNRVZFTlRIX1dQUknCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAoQklUKDI1KSB8IEJJVCgyNCkpCj4gwqAKPiDC
oCNkZWZpbmUgTUhQTUVWRU5UX0ZJTFRFUl9NQVNLwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAg
KE1IUE1FVkVOVF9CSVRfTUlOSMKgIHwgXAo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqAgTUhQTUVWRU5UX0JJVF9TSU5IwqAgfCBcCj4gZGlmZiAtLWdpdCBhL3RhcmdldC9yaXNjdi90
Y2cvY3NyLmMgYi90YXJnZXQvcmlzY3YvdGNnL2Nzci5jCj4gaW5kZXggYWY0NDRlM2U2Zi4uOTRh
NTdhNDU1MyAxMDA2NDQKPiAtLS0gYS90YXJnZXQvcmlzY3YvdGNnL2Nzci5jCj4gKysrIGIvdGFy
Z2V0L3Jpc2N2L3RjZy9jc3IuYwo+IEBAIC0xMjMwLDEzICsxMjMwLDE1IEBAIHN0YXRpYyBSSVND
VkV4Y2VwdGlvbgo+IHdyaXRlX21ocG1ldmVudChDUFVSSVNDVlN0YXRlICplbnYsIGludCBjc3Ju
bywKPiDCoMKgwqDCoCBpZiAocmlzY3ZfY3B1X214bChlbnYpID09IE1YTF9SVjMyKSB7Cj4gwqDC
oMKgwqDCoMKgwqDCoCBtaHBtZXZ0X3ZhbCA9IGRlcG9zaXQ2NChlbnYtPm1ocG1ldmVudF92YWxb
ZXZ0X2luZGV4XSwgMCwKPiAzMiwgdmFsKTsKPiDCoMKgwqDCoCB9IGVsc2Ugewo+IC3CoMKgwqDC
oMKgwqDCoCBpbmhfYXZhaWxfbWFzayA9IH5NSFBNRVZFTlRfRklMVEVSX01BU0sgfAo+IE1IUE1F
VkVOVF9CSVRfTUlOSDsKPiArwqDCoMKgwqDCoMKgwqAgaW5oX2F2YWlsX21hc2sgPSAofk1IUE1F
VkVOVF9GSUxURVJfTUFTSyB8Cj4gTUhQTUVWRU5UX0JJVF9NSU5IKSAmCj4gK8KgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB+TUhQTUVWRU5UX1dQUkk7Cj4g
wqDCoMKgwqDCoMKgwqDCoCBpbmhfYXZhaWxfbWFzayB8PSByaXNjdl9oYXNfZXh0KGVudiwgUlZV
KSA/Cj4gTUhQTUVWRU5UX0JJVF9VSU5IIDogMDsKPiDCoMKgwqDCoMKgwqDCoMKgIGluaF9hdmFp
bF9tYXNrIHw9IHJpc2N2X2hhc19leHQoZW52LCBSVlMpID8KPiBNSFBNRVZFTlRfQklUX1NJTkgg
OiAwOwo+IMKgwqDCoMKgwqDCoMKgwqAgaW5oX2F2YWlsX21hc2sgfD0gKHJpc2N2X2hhc19leHQo
ZW52LCBSVkgpICYmCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgIHJpc2N2X2hhc19leHQoZW52LCBSVlUpKSA/Cj4gTUhQTUVWRU5UX0JJVF9W
VUlOSCA6IDA7Cj4gwqDCoMKgwqDCoMKgwqDCoCBpbmhfYXZhaWxfbWFzayB8PSAocmlzY3ZfaGFz
X2V4dChlbnYsIFJWSCkgJiYKPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqAgcmlzY3ZfaGFzX2V4dChlbnYsIFJWUykpID8KPiBNSFBNRVZFTlRf
QklUX1ZTSU5IIDogMDsKPiArCj4gwqDCoMKgwqDCoMKgwqDCoCBtaHBtZXZ0X3ZhbCA9IHZhbCAm
IGluaF9hdmFpbF9tYXNrOwo+IMKgwqDCoMKgIH0KPiDCoAo+IEBAIC0xMjYzLDYgKzEyNjUsNyBA
QCBzdGF0aWMgUklTQ1ZFeGNlcHRpb24KPiB3cml0ZV9taHBtZXZlbnRoKENQVVJJU0NWU3RhdGUg
KmVudiwgaW50IGNzcm5vLAo+IMKgwqDCoMKgIHRhcmdldF91bG9uZyBpbmhfYXZhaWxfbWFzayA9
Cj4gKHRhcmdldF91bG9uZykofk1IUE1FVkVOVEhfRklMVEVSX01BU0sgfAo+IMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAKPiBNSFBNRVZFTlRIX0JJVF9NSU5IKTsK
PiDCoAo+ICvCoMKgwqAgaW5oX2F2YWlsX21hc2sgJj0gfk1IUE1FVkVOVEhfV1BSSTsKPiDCoMKg
wqDCoCBpbmhfYXZhaWxfbWFzayB8PSByaXNjdl9oYXNfZXh0KGVudiwgUlZVKSA/IE1IUE1FVkVO
VEhfQklUX1VJTkgKPiA6IDA7Cj4gwqDCoMKgwqAgaW5oX2F2YWlsX21hc2sgfD0gcmlzY3ZfaGFz
X2V4dChlbnYsIFJWUykgPyBNSFBNRVZFTlRIX0JJVF9TSU5ICj4gOiAwOwo+IMKgwqDCoMKgIGlu
aF9hdmFpbF9tYXNrIHw9IChyaXNjdl9oYXNfZXh0KGVudiwgUlZIKSAmJgo+IEBAIC0xNTMxLDcg
KzE1MzQsNyBAQCBzdGF0aWMgaW50IHJtd19jZF9taHBtZXZlbnQoQ1BVUklTQ1ZTdGF0ZSAqZW52
LAo+IGludCBldnRfaW5kZXgsCj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICp2YWwgJj0gfk1I
UE1FVkVOVF9CSVRfTUlOSDsKPiDCoMKgwqDCoMKgwqDCoMKgIH0KPiDCoMKgwqDCoCB9IGVsc2Ug
aWYgKHdyX21hc2spIHsKPiAtwqDCoMKgwqDCoMKgwqAgd3JfbWFzayAmPSB+TUhQTUVWRU5UX0JJ
VF9NSU5IOwo+ICvCoMKgwqDCoMKgwqDCoCB3cl9tYXNrICY9IH4oTUhQTUVWRU5UX0JJVF9NSU5I
IHwgTUhQTUVWRU5UX1dQUkkpOwo+IMKgwqDCoMKgwqDCoMKgwqAgLyogd3JfbWFzayBpcyA2NC1i
aXQgc28gdXBwZXIgMzIgYml0cyBvZiBtaHBtZXZ0X3ZhbCBhcmUKPiByZXRhaW5lZCAqLwo+IMKg
wqDCoMKgwqDCoMKgwqAgbWhwbWV2dF92YWwgPSAobmV3X3ZhbCAmIHdyX21hc2spIHwgKG1ocG1l
dnRfdmFsICYKPiB+d3JfbWFzayk7Cj4gwqDCoMKgwqDCoMKgwqDCoCBlbnYtPm1ocG1ldmVudF92
YWxbZXZ0X2luZGV4XSA9IG1ocG1ldnRfdmFsOwo+IEBAIC0xNTYwLDcgKzE1NjMsNyBAQCBzdGF0
aWMgaW50IHJtd19jZF9taHBtZXZlbnRoKENQVVJJU0NWU3RhdGUKPiAqZW52LCBpbnQgZXZ0X2lu
ZGV4LAo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAqdmFsICY9IH5NSFBNRVZFTlRIX0JJVF9N
SU5IOwo+IMKgwqDCoMKgwqDCoMKgwqAgfQo+IMKgwqDCoMKgIH0gZWxzZSBpZiAod3JfbWFzaykg
ewo+IC3CoMKgwqDCoMKgwqDCoCB3cl9tYXNrICY9IH5NSFBNRVZFTlRIX0JJVF9NSU5IOwo+ICvC
oMKgwqDCoMKgwqDCoCB3cl9tYXNrICY9IH4oTUhQTUVWRU5USF9CSVRfTUlOSCB8IE1IUE1FVkVO
VEhfV1BSSSk7Cj4gwqDCoMKgwqDCoMKgwqDCoCBtaHBtZXZ0aF92YWwgPSAobmV3X3ZhbCAmIHdy
X21hc2spIHwgKG1ocG1ldnRoX3ZhbCAmCj4gfndyX21hc2spOwo+IMKgwqDCoMKgwqDCoMKgwqAg
bWhwbWV2dF92YWwgPSBkZXBvc2l0NjQobWhwbWV2dF92YWwsIDMyLCAzMiwgbWhwbWV2dGhfdmFs
KTsKPiDCoMKgwqDCoMKgwqDCoMKgIGVudi0+bWhwbWV2ZW50X3ZhbFtldnRfaW5kZXhdID0gbWhw
bWV2dF92YWw7Cg==

