Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66362606A32D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 07:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=A6Hr2BID
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeSok-0002DM-BO; Fri, 18 Dec 2026 02:55:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2141602904@qq.com>) id 1xeSoh-0002Cs-KX
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 02:55:51 -0500
Received: from out203-205-221-236.mail.qq.com ([203.205.221.236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2141602904@qq.com>) id 1xeSoc-0000AT-SG
 for qemu-devel@nongnu.org; Fri, 18 Dec 2026 02:55:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797580539; bh=T799zjno63gXMhu7AMR0MGYAidUCC8l90re96EBFYw4=;
 h=From:To:Cc:Subject:Date:References:In-Reply-To;
 b=A6Hr2BID5sh+79lQMQRQdys4omcdy3WhLrBxrCmg3Kh2FIZL3w5GsVqrRfq63UzhW
 tSVMLRpHiaEiGanFzPUm1NVP7cc2IFkhEEX21MvlKq7b/Esf4zGoajRy7ReZqi31gY
 Su3NU8Ghl20+kzaXwmLQ/YujiRcLnzjwVi6UDwV8=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-XMAILINFO: MjIJoT1b4qeJMJPXnuOgpCV9UsEGWeFoYZLuMmmTVS61M8J3dLWSjtt3J6NU4t
 02Odp7UAO4nvSUTOAWWJbMiMhtOhmFm5J99eqyOto04SdeUicoK7PYhpuhmOAcZnfPkeqAOyAA+oy
 EaiZzwFjM9kn3DQVvUNJKQiGEIAtnl/zuNy6Tt+uZhar/R2SaUI7J5+k/hT23qZWnBnvozgWMekDN
 g+LSI9y2zRMYFcYXHmpxQqNYHxFH2rTxUdqcQImBzyXAbNcZaPGBlNq5gaPN1Lp6KYxx/SfPRVhRc
 ZdmGBCAfQZaQekqI8uMfxROeAa4hoJjyxaGmVh2aK0RoIcZ8uBx9YyHK3Sb7aDB3tOKdDP7bl2Wfq
 HMzH/oVMJfxpDP9ZdrREw4Al8T5mJg8wJUUEl34B2fCyeao7BTws/MeXeOD1VRy2V4YqWh1ecLP3X
 9iygvydt6t3at8JNpG1UrNXVx2N6+vl2iy0H/0Tm/nEB3wXBErGI2+230HsXOnQhynAON07qLbt7u
 5tAHVkxt7gKPy6ZVDcHhhfPnzABXWcOsILLVnGCoZT/JeqnXbYn9zvVAvo1EMvNzFNXQxumya6hN/
 rI7zBj7wHQ2wSWzRvRmoRM22l4a+mVNKiAIf3CP0ip1ix6txNNNEyAqkx9l2f6lktlfL1Xh867y1G
 m2RID/n6lfQZ2IvpaUJ8vd96LEpAkPeH+I1O3detEssr/DfoTvPjPSM71W458a8HlSEg29EIRVeDK
 F+Xz2fdqf0fwJw0nTA7kpCfEGrPxr9ywAUrGNRyEHubDszqZl/PCKfnAGwZvJiKTzvAyRjMmxCKat
 YQ3FChk7WiKCRjz1UBsfzQTqKQivCZE9J8S44NA9L84166UJehOYp8aoQFYqYWC0WsZQr8uK8R+dl
 4doNx9gZswShNU5sL4Wkd3hDhiDsLv/Fg+rMinL2UyQh208Hp+F1ikmw/EJ250xBBiEFrIlcRurOz
 wz+N9z4wXYsFY4JVPwt48HVen1JO5sL2vg3Lr8Xnyt4b+w9+jYD7BfktQ7em91+9O9ob5jnMwE6mq
 XrdfU
From: "=?utf-8?B?6ZmI5LmF57Ku?=" <2141602904@qq.com>
To: "=?utf-8?B?QWxlamFuZHJvIEx1Y2Vybw==?=" <aleszlucero@gmail.com>
Cc: "=?utf-8?B?cWVtdS1kZXZlbA==?=" <qemu-devel@nongnu.org>,
 "=?utf-8?B?YWxleC5iZW5uZWU=?=" <alex.bennee@linaro.org>,
 "=?utf-8?B?cGllcnJpY2suYm91dmllcg==?=" <pierrick.bouvier@oss.qualcomm.com>,
 "=?utf-8?B?ZXJkbmF4ZQ==?=" <erdnaxe@crans.org>
Subject: Re: [PATCH] contrib/plugins/hwprofile: Fix missing output for a
 single device
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/alternative;
 boundary="----=_NextPart_6B24E6FA_75D57E80_20322A04"
Content-Transfer-Encoding: 8Bit
Date: Fri, 18 Dec 2026 15:55:38 +0800
X-Priority: 3
Message-ID: <tencent_69EB72379E3072C7E99D313959DC608FA608@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <tencent_D3B0DC3D8FF3EB5737203010C7ED9DA93908@qq.com>
 <CAHDi9tpHTjABp=L-NciXmX=i886942gHZsMDsegR5Pvn63AttQ@mail.gmail.com>
In-Reply-To: <CAHDi9tpHTjABp=L-NciXmX=i886942gHZsMDsegR5Pvn63AttQ@mail.gmail.com>
X-QQ-mid: xmsezc57-0t1797580538tj9vr4lyy
Received-SPF: pass client-ip=203.205.221.236; envelope-from=2141602904@qq.com;
 helo=out203-205-221-236.mail.qq.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
 HTML_MESSAGE=0.001, NO_FM_NAME_IP_HOSTN=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.

------=_NextPart_6B24E6FA_75D57E80_20322A04
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64

SGkgQWxlamFuZHJvLA0KDQpUaGFuayB5b3UgZm9yIHRha2luZyB0aGUgdGltZSB0byB0ZXN0
IHRoaXMgb24gSGV4YWdvbiBhbmQgZm9yIHBvaW50aW5nIG91dCB0aGUgbWVtb3J5IGxlYWsh
DQoNCkkgYWxzbyBub3RpY2VkIHRoaXMgaXNzdWUgZHVyaW5nIG15IGVhcmxpZXIgdGVzdGlu
ZyBhbmQgaGF2ZSBhbHJlYWR5IHByZXBhcmVkIGFuZCB0ZXN0ZWQgYSBzZXBhcmF0ZSBwYXRj
aCBmb3IgaXQuIEkgb3JpZ2luYWxseSBwbGFubmVkIHRvIHN1Ym1pdCBpdCBhZnRlciB0aGlz
IHBhdGNoIHdhcyBtZXJnZWQuDQoNCkluIGFkZGl0aW9uIHRvIHRoZSBkZXZpY2UgbGlzdCB5
b3UgbWVudGlvbmVkLCBJIGZvdW5kIHRoYXQgdGhlIGxpc3RzIHJldHVybmVkIGJ5IGdfaGFz
aF90YWJsZV9nZXRfdmFsdWVzKHJlYy0mZ3Q7ZGV0YWlsKSZuYnNwO2FyZSBuZXZlciBmcmVl
ZCBlaXRoZXIuIE15IHBhdGNoIGFkZHJlc3NlcyBib3RoIGxlYWtzIGJ5IHJldGFpbmluZyB0
aGUgaGVhZHMgb2YgdGhlIHNvcnRlZCBsaXN0cyBhbmQgZnJlZWluZyB0aGVtIGFmdGVyIHRy
YXZlcnNhbC4NCg0KTWF5IEkgYXNrIGlmIHlvdSd2ZSBhbHJlYWR5IHN0YXJ0ZWQgd29ya2lu
ZyBvbiB0aGlzPyBJJ2QgYmUgaGFwcHkgdG8gY29vcmRpbmF0ZSB3aXRoIHlvdSB0byBhdm9p
ZCBkdXBsaWNhdGluZyBvdXIgZWZmb3J0cy4NCg0KQmVzdCByZWdhcmRzLA0KY2hlbmppdWxp
YW5n

------=_NextPart_6B24E6FA_75D57E80_20322A04
Content-Type: text/html;
	charset="utf-8"
Content-Transfer-Encoding: base64

PHAgc3R5bGU9ImxpbmUtaGVpZ2h0OiAxLjU7Ij48c3BhbiBzdHlsZT0iY29sb3I6IHJnYigw
LCAwLCAwKTsiPkhpIEFsZWphbmRybyw8L3NwYW4+PC9wPjxwIHN0eWxlPSJsaW5lLWhlaWdo
dDogMS41OyI+PHNwYW4gc3R5bGU9ImNvbG9yOiByZ2IoMCwgMCwgMCk7Ij5UaGFuayB5b3Ug
Zm9yIHRha2luZyB0aGUgdGltZSB0byB0ZXN0IHRoaXMgb24gSGV4YWdvbiBhbmQgZm9yIHBv
aW50aW5nIG91dCB0aGUgbWVtb3J5IGxlYWshPC9zcGFuPjwvcD48cCBzdHlsZT0ibGluZS1o
ZWlnaHQ6IDEuNTsiPjxzcGFuIHN0eWxlPSJjb2xvcjogcmdiKDAsIDAsIDApOyI+SSBhbHNv
IG5vdGljZWQgdGhpcyBpc3N1ZSBkdXJpbmcgbXkgZWFybGllciB0ZXN0aW5nIGFuZCBoYXZl
IGFscmVhZHkgcHJlcGFyZWQgYW5kIHRlc3RlZCBhIHNlcGFyYXRlIHBhdGNoIGZvciBpdC4g
SSBvcmlnaW5hbGx5IHBsYW5uZWQgdG8gc3VibWl0IGl0IGFmdGVyIHRoaXMgcGF0Y2ggd2Fz
IG1lcmdlZC48L3NwYW4+PC9wPjxwIHN0eWxlPSJsaW5lLWhlaWdodDogMS41OyI+PHNwYW4g
c3R5bGU9ImNvbG9yOiByZ2IoMCwgMCwgMCk7Ij5JbiBhZGRpdGlvbiB0byB0aGUgZGV2aWNl
IGxpc3QgeW91IG1lbnRpb25lZCwgSSBmb3VuZCB0aGF0IHRoZSBsaXN0cyByZXR1cm5lZCBi
eSA8Y29kZT5nX2hhc2hfdGFibGVfZ2V0X3ZhbHVlcyhyZWMtJmd0O2RldGFpbCk8L2NvZGU+
Jm5ic3A7YXJlIG5ldmVyIGZyZWVkIGVpdGhlci4gTXkgcGF0Y2ggYWRkcmVzc2VzIGJvdGgg
bGVha3MgYnkgcmV0YWluaW5nIHRoZSBoZWFkcyBvZiB0aGUgc29ydGVkIGxpc3RzIGFuZCBm
cmVlaW5nIHRoZW0gYWZ0ZXIgdHJhdmVyc2FsLjwvc3Bhbj48L3A+PHAgc3R5bGU9ImxpbmUt
aGVpZ2h0OiAxLjU7Ij48c3BhbiBzdHlsZT0iY29sb3I6IHJnYigwLCAwLCAwKTsiPk1heSBJ
IGFzayBpZiB5b3UndmUgYWxyZWFkeSBzdGFydGVkIHdvcmtpbmcgb24gdGhpcz8gSSdkIGJl
IGhhcHB5IHRvIGNvb3JkaW5hdGUgd2l0aCB5b3UgdG8gYXZvaWQgZHVwbGljYXRpbmcgb3Vy
IGVmZm9ydHMuPC9zcGFuPjwvcD48cCBzdHlsZT0ibGluZS1oZWlnaHQ6IDEuNTsiPjxzcGFu
IHN0eWxlPSJjb2xvcjogcmdiKDAsIDAsIDApOyI+QmVzdCByZWdhcmRzLDxiciAgLz5jaGVu
aml1bGlhbmc8L3NwYW4+PC9wPg==

------=_NextPart_6B24E6FA_75D57E80_20322A04--


