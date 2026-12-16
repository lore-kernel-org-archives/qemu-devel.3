Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28E6606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=alistair23.me header.i=@alistair23.me header.a=rsa-sha256 header.s=fm1 header.b=fg8hnO4W;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gbWMB2IL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdcvg-0002kR-Hi; Tue, 15 Dec 2026 19:31:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdcve-0002js-Hh
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:31:34 -0500
Received: from fhigh-b8-smtp.messagingengine.com ([202.12.124.159])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alistair@alistair23.me>)
 id 1xdcvc-0001lJ-JR
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 19:31:34 -0500
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfhigh.stl.internal (Postfix) with ESMTP id 75B177A0115
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 19:31:31 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 19:31:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alistair23.me;
 h=cc:cc:content-transfer-encoding:content-type:content-type
 :date:date:from:from:in-reply-to:in-reply-to:message-id
 :mime-version:references:reply-to:subject:subject:to:to; s=fm1;
 t=1797381091; x=1797467491; bh=8KO14ZzyKaFHnwb/CeelewXaAcz1InVU
 uK2Fe1IwYU4=; b=fg8hnO4WZFBfpLSgTemjVFwEF3bMCd2dd3mvbddCCPQ77SE8
 v8YEjbTixbVwk1big2L6p/iS6I5f3BiUsmxPpfpBbz9Ncox6gUjVaht1z88MJi+5
 Sk8xeai+zTm8m4R+IKgAPq64iIDvQlbHaQNOidlkg2e3fjRjtav/62uMd4dFAUD5
 fEmOhJZcOYR6xCbD/2b8laygCpES7miM+TS+qaHWqGKz5HaUqqGiWD3vmaqS7Xol
 vqL+iiZLFdostIxwYNOVJ7g9Fvr8nlzLZehuP/8SFtXj+kcquis5j+ViDUC0G8H5
 d+IxArzw8JAccwyO+cc+quceLIULdAoAYkql7A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797381091; x=
 1797467491; bh=8KO14ZzyKaFHnwb/CeelewXaAcz1InVUuK2Fe1IwYU4=; b=g
 bWMB2ILg71piTZSduA6EWGpaPd9r52os3fpVlJCxntGmRoNCCJgxZNruLboOprco
 8FOcCgDiPS954/w3bZOay2AeUq3RnxH4ACYwURv9QKIWD0iPEJTaCoBzC43iYmi7
 HE4nVX+r2n/e79TUeJ/9AJr+qqrMmVxBU8ElSVjZ2t1pOrGAbIoBNoJlzfyTpzJ5
 sLKYAtWWiIKu8RxRgnTJiIlAZ78dK9HMxm67swJ8+nfXPSLe6dn5nnPdggBSsCKl
 eZLIT5+dxiGpo2KcIg7Q8OqysCeRA5r8RT1krP4/fWTMVS1oZ5yh8cvKJpBQrCY0
 KAWw8SWj7SRjoniu8ZI+Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=alistair23.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797381091; d=alistair23.me;
 mf=PGFsaXN0YWlyQGFsaXN0YWlyMjMubWU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=;
 s=fm1:rsa-sha256:HMVWEqJQNuNNxDaPPv4swOiLSpinwwXCZk4XRvbPAPIXXIt
 7dANXrOy9qxQFUShY/B8lopicraDPYktDdYOge1t7Lf6G7Ql4AsACp/cNmCgT+kf
 QZ915BUtkvNI4+/sWEJ5eZ08yfbtSWWOT2+8hDnI7tqXik8QR8uPbmnHqHGUSEXp
 ZL+ArBTMdtrSk+MIgFjNtzZTvcgnZfoU4vw6zDSAmyMJhjUKQ32dZqVL/F60fnb+
 6u9UGRpusIGg63hasvb/FNth4nVTmo42iLOv/CfZMswzwdZXPQOUF85AAEhiLiBL
 0b0Gtlxpj7QPCVcVprYvv64Fd38Pg5Sy9nUHQNg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=13;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to,
 user-agent;
Message-Instance: m=1;
 h=sha256:0vOOROJH3g5uBq+UapsBqi3LTE4E3MhvyaArswPR2ig=:8KO14ZzyKaFHnwb/CeelewXaAcz1InVUuK2Fe1IwYU4=;
X-ME-Sender: <xms:4tshazGD3pUqiWWugIq_LuCo-h53ZTitMcWu3IrRIDIY2P2TXflFwA>
 <xme:4tsha1SXVDY7XFYvh7joIbZ_pKCXPO_u-NhxCbGyfxmok7Ivqi862oYnFDLhXwWhU
 FDeijgDx697jiLuz14H9YfxmG4gnZRlvuB4b8w4pDN8KkU1j5Wrf-g>
X-ME-Received: <xmr:4tsha5YW6vxRu-wWoD_WZ5zUW8aUFncpzGFvuQb2hHGNNC4UmtS_zQ7CSq4dRtMtg3AWp3F_0v2M0qO3c2wY82Qf5z0>
X-ME-Proxy-Cause: dmFkZTE7++Kzv0CtKx6yt1NyygfPEs6HgPEFBSmfYsJtaXF8W917s7Ern074iodRTmotSZ
 ml2Y0usNJfoJo+JKci7HL610lyOf5K6x7w7ZD/l56wTyTC6WyLZuk6iCtZrSdhxaplcsDg
 dphnlmJU7z8VKVTfFIK1ehzEJ8MbcwheBmIDRVT56f/Za6GlAx+XayH57WIUBIW+Ah+obs
 Et4/ydvXevgV+OX6DEJ8jLAGGhw38O57zf7E1A38uHtkNAQe/Z1p4dYQOpbeGkrNjG0xb5
 BL+3hl0T2Wkf9Mu1jHqM+tObRiOtqLa04RSLI1H0zA1s5QKjkF0x8S7x9Gn0fgtE1y4BBP
 YrVPCj73a+2fwlH3l4NbnW1GhJd3OBP81jVqCZcWNGp3C36TFN7kXQVfTmfF1tD/MSSTDb
 SBP3nSmQMuqDbRECMJd7iSGf1EnUB7Op06CW6b6S8gYAkwCededqiNB4P9/hfXX+fQ9VdL
 w96AVkGq3lfni9azFfWumcYz9vKzKiwfV5NLWgEDKRzpwdCw7TpbKSG+xUMQ3RQX7B1WEQ
 F9TavgsekHD+Vrs9kPEIRtw55n1p186cLXl7w8LlTKssJGB7XCN1Js9BfgfT0LcKiqfZ80
 7Bdu7dZZBnLAAMY3YcmIj4mrVqG2+YGXMLBekj5WvhLqxWdUj1/iL4kE4QXg
X-ME-Proxy: <xmx:4tshaw0Y4PcrGjK2hcWockFXvRiEeNFrIzZn8O6dn0cIfV6BOovXrQ>
 <xmx:4tsha8rnCBsoarcFoeM1Clo6KaikaGMbga4LPw0E5xPUbHKoJZYojw>
 <xmx:4tsha_MTDtVePJsFoGZ5VDRXspK4LboH-Cfp7qBak8bKvtl8_UwADg>
 <xmx:4tsha1oJle4H8uimwCKuO3B2_Y121bfaAlbuxIWowsOOI9KdwqqQ4A>
 <xmx:49sha-JX7M-de_616dO8K8Lsk3Ipiu3ASlUL6LrdCGGd30STJSvjyHEq>
Feedback-ID: ifd214418:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 19:31:27 -0500 (EST)
Message-ID: <efa475f7cc6337ea1c5f282c5796a4009319ee5d.camel@alistair23.me>
Subject: Re: [PATCH v2] target/riscv: fix WPRI handling in mhpmevent CSRs
From: Alistair <alistair@alistair23.me>
To: Dmitry Kokorev <domestos48@mail.ru>, qemu-devel@nongnu.org
Cc: alistair.francis@wdc.com, chao.liu@processmission.com, 
 daniel.barboza@oss.qualcomm.com, liwei1518@gmail.com, palmer@dabbelt.com, 
 qemu-riscv@nongnu.org, zhiwei_liu@linux.alibaba.com
Date: Wed, 16 Dec 2026 10:31:25 +1000
In-Reply-To: <20261111200924.49157-1-domestos48@mail.ru>
References: <20261111200924.49157-1-domestos48@mail.ru>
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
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
PGRvbWVzdG9zNDhAbWFpbC5ydT4KClRoYW5rcyEKCkFwcGxpZWQgdG8gcmlzY3YtdG8tYXBwbHku
bmV4dAoKQWxpc3RhaXIKCj4gCj4gLS0tCj4gdjI6Cj4gLSBEcm9wIGV4cGxpY2l0IHByZXNlcnZh
dGlvbiBvZiBtaHBtZXZlbnQgV1BSSSBiaXRzLgo+IAo+IMKgdGFyZ2V0L3Jpc2N2L2NwdV9iaXRz
LmggfCAyICsrCj4gwqB0YXJnZXQvcmlzY3YvdGNnL2Nzci5jwqAgfCA5ICsrKysrKy0tLQo+IMKg
MiBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pCj4gCj4gZGlm
ZiAtLWdpdCBhL3RhcmdldC9yaXNjdi9jcHVfYml0cy5oIGIvdGFyZ2V0L3Jpc2N2L2NwdV9iaXRz
LmgKPiBpbmRleCAzNTc5Nzg5YTFmLi4zZGY5ZWE0ZWMzIDEwMDY0NAo+IC0tLSBhL3RhcmdldC9y
aXNjdi9jcHVfYml0cy5oCj4gKysrIGIvdGFyZ2V0L3Jpc2N2L2NwdV9iaXRzLmgKPiBAQCAtMTE2
MSw2ICsxMTYxLDggQEAgdHlwZWRlZiBlbnVtIENUUlR5cGUgewo+IMKgI2RlZmluZSBNSFBNRVZF
TlRIX0JJVF9WU0lOSMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgQklUKDI3KQo+IMKgI2Rl
ZmluZSBNSFBNRVZFTlRfQklUX1ZVSU5IwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIEJJ
VF9VTEwoNTgpCj4gwqAjZGVmaW5lIE1IUE1FVkVOVEhfQklUX1ZVSU5IwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoCBCSVQoMjYpCj4gKyNkZWZpbmUgTUhQTUVWRU5UX1dQUknCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIChCSVRfVUxMKDU3KSB8Cj4gQklUX1VMTCg1
NikpCj4gKyNkZWZpbmUgTUhQTUVWRU5USF9XUFJJwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqAgKEJJVCgyNSkgfCBCSVQoMjQpKQo+IMKgCj4gwqAjZGVmaW5lIE1IUE1FVkVO
VF9GSUxURVJfTUFTS8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIChNSFBNRVZFTlRfQklUX01J
TkjCoCB8IFwKPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIE1IUE1FVkVOVF9CSVRf
U0lOSMKgIHwgXAo+IGRpZmYgLS1naXQgYS90YXJnZXQvcmlzY3YvdGNnL2Nzci5jIGIvdGFyZ2V0
L3Jpc2N2L3RjZy9jc3IuYwo+IGluZGV4IGFmNDQ0ZTNlNmYuLjk0YTU3YTQ1NTMgMTAwNjQ0Cj4g
LS0tIGEvdGFyZ2V0L3Jpc2N2L3RjZy9jc3IuYwo+ICsrKyBiL3RhcmdldC9yaXNjdi90Y2cvY3Ny
LmMKPiBAQCAtMTIzMCwxMyArMTIzMCwxNSBAQCBzdGF0aWMgUklTQ1ZFeGNlcHRpb24KPiB3cml0
ZV9taHBtZXZlbnQoQ1BVUklTQ1ZTdGF0ZSAqZW52LCBpbnQgY3Nybm8sCj4gwqDCoMKgwqAgaWYg
KHJpc2N2X2NwdV9teGwoZW52KSA9PSBNWExfUlYzMikgewo+IMKgwqDCoMKgwqDCoMKgwqAgbWhw
bWV2dF92YWwgPSBkZXBvc2l0NjQoZW52LT5taHBtZXZlbnRfdmFsW2V2dF9pbmRleF0sIDAsCj4g
MzIsIHZhbCk7Cj4gwqDCoMKgwqAgfSBlbHNlIHsKPiAtwqDCoMKgwqDCoMKgwqAgaW5oX2F2YWls
X21hc2sgPSB+TUhQTUVWRU5UX0ZJTFRFUl9NQVNLIHwKPiBNSFBNRVZFTlRfQklUX01JTkg7Cj4g
K8KgwqDCoMKgwqDCoMKgIGluaF9hdmFpbF9tYXNrID0gKH5NSFBNRVZFTlRfRklMVEVSX01BU0sg
fAo+IE1IUE1FVkVOVF9CSVRfTUlOSCkgJgo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqAgfk1IUE1FVkVOVF9XUFJJOwo+IMKgwqDCoMKgwqDCoMKgwqAg
aW5oX2F2YWlsX21hc2sgfD0gcmlzY3ZfaGFzX2V4dChlbnYsIFJWVSkgPwo+IE1IUE1FVkVOVF9C
SVRfVUlOSCA6IDA7Cj4gwqDCoMKgwqDCoMKgwqDCoCBpbmhfYXZhaWxfbWFzayB8PSByaXNjdl9o
YXNfZXh0KGVudiwgUlZTKSA/Cj4gTUhQTUVWRU5UX0JJVF9TSU5IIDogMDsKPiDCoMKgwqDCoMKg
wqDCoMKgIGluaF9hdmFpbF9tYXNrIHw9IChyaXNjdl9oYXNfZXh0KGVudiwgUlZIKSAmJgo+IMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCByaXNj
dl9oYXNfZXh0KGVudiwgUlZVKSkgPwo+IE1IUE1FVkVOVF9CSVRfVlVJTkggOiAwOwo+IMKgwqDC
oMKgwqDCoMKgwqAgaW5oX2F2YWlsX21hc2sgfD0gKHJpc2N2X2hhc19leHQoZW52LCBSVkgpICYm
Cj4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
IHJpc2N2X2hhc19leHQoZW52LCBSVlMpKSA/Cj4gTUhQTUVWRU5UX0JJVF9WU0lOSCA6IDA7Cj4g
Kwo+IMKgwqDCoMKgwqDCoMKgwqAgbWhwbWV2dF92YWwgPSB2YWwgJiBpbmhfYXZhaWxfbWFzazsK
PiDCoMKgwqDCoCB9Cj4gwqAKPiBAQCAtMTI2Myw2ICsxMjY1LDcgQEAgc3RhdGljIFJJU0NWRXhj
ZXB0aW9uCj4gd3JpdGVfbWhwbWV2ZW50aChDUFVSSVNDVlN0YXRlICplbnYsIGludCBjc3JubywK
PiDCoMKgwqDCoCB0YXJnZXRfdWxvbmcgaW5oX2F2YWlsX21hc2sgPQo+ICh0YXJnZXRfdWxvbmcp
KH5NSFBNRVZFTlRIX0ZJTFRFUl9NQVNLIHwKPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgCj4gTUhQTUVWRU5USF9CSVRfTUlOSCk7Cj4gwqAKPiArwqDCoMKgIGlu
aF9hdmFpbF9tYXNrICY9IH5NSFBNRVZFTlRIX1dQUkk7Cj4gwqDCoMKgwqAgaW5oX2F2YWlsX21h
c2sgfD0gcmlzY3ZfaGFzX2V4dChlbnYsIFJWVSkgPyBNSFBNRVZFTlRIX0JJVF9VSU5ICj4gOiAw
Owo+IMKgwqDCoMKgIGluaF9hdmFpbF9tYXNrIHw9IHJpc2N2X2hhc19leHQoZW52LCBSVlMpID8g
TUhQTUVWRU5USF9CSVRfU0lOSAo+IDogMDsKPiDCoMKgwqDCoCBpbmhfYXZhaWxfbWFzayB8PSAo
cmlzY3ZfaGFzX2V4dChlbnYsIFJWSCkgJiYKPiBAQCAtMTUzMSw3ICsxNTM0LDcgQEAgc3RhdGlj
IGludCBybXdfY2RfbWhwbWV2ZW50KENQVVJJU0NWU3RhdGUgKmVudiwKPiBpbnQgZXZ0X2luZGV4
LAo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCAqdmFsICY9IH5NSFBNRVZFTlRfQklUX01JTkg7
Cj4gwqDCoMKgwqDCoMKgwqDCoCB9Cj4gwqDCoMKgwqAgfSBlbHNlIGlmICh3cl9tYXNrKSB7Cj4g
LcKgwqDCoMKgwqDCoMKgIHdyX21hc2sgJj0gfk1IUE1FVkVOVF9CSVRfTUlOSDsKPiArwqDCoMKg
wqDCoMKgwqAgd3JfbWFzayAmPSB+KE1IUE1FVkVOVF9CSVRfTUlOSCB8IE1IUE1FVkVOVF9XUFJJ
KTsKPiDCoMKgwqDCoMKgwqDCoMKgIC8qIHdyX21hc2sgaXMgNjQtYml0IHNvIHVwcGVyIDMyIGJp
dHMgb2YgbWhwbWV2dF92YWwgYXJlCj4gcmV0YWluZWQgKi8KPiDCoMKgwqDCoMKgwqDCoMKgIG1o
cG1ldnRfdmFsID0gKG5ld192YWwgJiB3cl9tYXNrKSB8IChtaHBtZXZ0X3ZhbCAmCj4gfndyX21h
c2spOwo+IMKgwqDCoMKgwqDCoMKgwqAgZW52LT5taHBtZXZlbnRfdmFsW2V2dF9pbmRleF0gPSBt
aHBtZXZ0X3ZhbDsKPiBAQCAtMTU2MCw3ICsxNTYzLDcgQEAgc3RhdGljIGludCBybXdfY2RfbWhw
bWV2ZW50aChDUFVSSVNDVlN0YXRlCj4gKmVudiwgaW50IGV2dF9pbmRleCwKPiDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqAgKnZhbCAmPSB+TUhQTUVWRU5USF9CSVRfTUlOSDsKPiDCoMKgwqDCoMKg
wqDCoMKgIH0KPiDCoMKgwqDCoCB9IGVsc2UgaWYgKHdyX21hc2spIHsKPiAtwqDCoMKgwqDCoMKg
wqAgd3JfbWFzayAmPSB+TUhQTUVWRU5USF9CSVRfTUlOSDsKPiArwqDCoMKgwqDCoMKgwqAgd3Jf
bWFzayAmPSB+KE1IUE1FVkVOVEhfQklUX01JTkggfCBNSFBNRVZFTlRIX1dQUkkpOwo+IMKgwqDC
oMKgwqDCoMKgwqAgbWhwbWV2dGhfdmFsID0gKG5ld192YWwgJiB3cl9tYXNrKSB8IChtaHBtZXZ0
aF92YWwgJgo+IH53cl9tYXNrKTsKPiDCoMKgwqDCoMKgwqDCoMKgIG1ocG1ldnRfdmFsID0gZGVw
b3NpdDY0KG1ocG1ldnRfdmFsLCAzMiwgMzIsIG1ocG1ldnRoX3ZhbCk7Cj4gwqDCoMKgwqDCoMKg
wqDCoCBlbnYtPm1ocG1ldmVudF92YWxbZXZ0X2luZGV4XSA9IG1ocG1ldnRfdmFsOwo=

