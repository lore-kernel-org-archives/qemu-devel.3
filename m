Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7D8606A334
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 20:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=urUzIYa4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xb1Ug-0005Bj-Ne; Tue, 08 Dec 2026 15:08:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lanbinfeng2026@qq.com>)
 id 1xaypO-0004Vp-K9
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 12:18:17 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.44])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lanbinfeng2026@qq.com>)
 id 1xaypK-00068P-HE
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 12:18:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1796750279; bh=7igHXw5aBlBjRqEvccy0TsnJfx0j6nHn7W0mt7/mqwo=;
 h=From:To:Subject:Date;
 b=urUzIYa4N6HVv/7XQvawlJNUGTmcT/fqsPNipA9lvcdKp0Far+vguqLpqWq1kqzvO
 WQ4g3AhINnDJU8ZoBihbcFIWQlyQroaBYNlQ1SAZIi2qPxjU7W220BFIVtBFOVRcxu
 YoNro3bwuVrX8RXo7FlvUEitEAhndx/BCJVm3aCQ=
X-QQ-FEAT: 3C1WcPM5lQ6h+LnY7hJWb5Md+mCyKR+P
X-QQ-SSF: 0000000000000010000000000000
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-XMAILINFO: McF9JvsryK5JEt8BZFKqC1y8YFKB64cArr96//PVqSC+jDarbnKiOZI0DtU6S2
 L/r12/N2A0RUOD0Qu/dOKQ8M3ZqKU/liyQJ6mHqjHZ7CexbkvQTBaUvJZtDMyYfa53k5UvPkc4sQy
 cjwY7+uBxN44rsnd1/AdyFfxDWLXoKFcEip6+UHdFHpHtfmk627NnzKJqAorejT0kRtFGbWLi1gkQ
 8ucLSWndER7kYoOqmhu8uxzVKJTZ4GwkMLTwfxNSprQ/FZliTt5AxEqs7hEphCLnXawIXezMhQsga
 xDxKgyc5VnUJG25MLN47SZgOVcSv0AZ09KOP4DbCfJLQm0+rA8T0RMxKeKxp83yDhOK413OUe7Pj1
 iUFfLn8h0CYUAURnd7r2eUR3T/cnFOW9CTK5m+eETD2pKmqDWwRgOR95hG583nVS9JmUE5xTo6EaK
 sHv9Il4hxMcZeVxAOuf/e2reN7/FyU6xB9mFLc96JkqOceERG5JlCftrCrFA/gRGDyQQ6UKh0sV0W
 41zFEyaZhe31d8BWdQuJ53x3G75zxvhUH9zYSSpOmVgxd1pIR89F5ryD9v7+nKpIZu46ciYQ7hr/V
 KgJyMTt1GDNPueHusASUcFif7uMkL6OnAiPqFQR93B/aTgmZ6CAXtklyQP1kbBdShmkeSxcj8MDQk
 SAAZtLMsYh2PxfpF0fyZfLp33vnPIn8rPR+ZzULvK3bmzwjBOar5KqcyBUKwdb7hHrNUDfKJLhzmC
 2gwgXj8rjeus4fkAKwHcg8/ExZ6NXvY4DUfofDUB2mHzXiKtbcoCMDEhweOSWTKBd/kG9cl2c3OZc
 JqLIe48EEr/ggiGKtlZrgtLzmIeM81P0plHDMT2sQ/7HIrWaBzVOXtpqFa5R0cpkogIFceIeoJD5p
 dmcxXXP2U79TW/bFqLkVELaQphIwpp2CcI8erbmg5ZiXP2Vt06iBPI5Ez49VqrszrZHilLGNrNUxg
 5h9eSvHaevt8XhVc+hAxFwGYUY8+wJQ11mDHg9Y0i7eXhgayqdeAo3nKOmlYm4Z1FLLlzvr1BQmxw
 9XAGFBluM025V+8NXxDYx0YVaerel/4KAV+YouiybvB2S6Ht/8Y/JWrTqVA==
X-HAS-ATTACH: no
X-QQ-BUSINESS-ORIGIN: 2
X-QQ-STYLE: 
X-QQ-mid: webmail648t1796750211t1637278
From: "=?ISO-8859-1?B?bGFuYmluZmVuZzIwMjY=?=" <lanbinfeng2026@qq.com>
To: "=?ISO-8859-1?B?cWVtdS1kZXZlbA==?=" <qemu-devel@nongnu.org>
Subject: Question About Kernel Configuration Requirements for libvirt/virsh
 Networking
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/alternative;
 boundary="----=_NextPart_6B183B82_114D4EB8_21F14D1E"
Content-Transfer-Encoding: 8Bit
Date: Wed, 9 Dec 2026 01:16:50 +0800
X-Priority: 3
Message-ID: <tencent_91D48C836361FD73052B2073035804359309@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
Received-SPF: pass client-ip=43.163.128.44; envelope-from=lanbinfeng2026@qq.com;
 helo=xmbghk7.mail.qq.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, FROM_EXCESS_BASE64=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:08:56 -0500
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
	FROM_EXCESS_BASE64,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.

------=_NextPart_6B183B82_114D4EB8_21F14D1E
Content-Type: text/plain;
	charset="ISO-8859-1"
Content-Transfer-Encoding: base64

SGksDQoNCg0KSSdtIHJ1bm5pbmcgTGludXggb24gYSBrZXJuZWwgdGhhdCBJIGNvbmZpZ3Vy
ZWQgbXlzZWxmIHdpdGggYSBmYWlybHkgbWluaW1hbCBzZXR1cC4gV2hlbiBJIHJ1biB2aXJz
aCBuZXQtc3RhcnQgZGVmYXVsdCBvbiB0aGlzIGtlcm5lbCwgSSBnZXQgdGhlIGZvbGxvd2lu
ZyBlcnJvcjoNCg0KDQplcnJvcjogRmFpbGVkIHRvIHN0YXJ0IG5ldHdvcmsgZGVmYXVsdA0K
ZXJyb3I6IGludGVybmFsIGVycm9yOiBDaGlsZCBwcm9jZXNzICh0YyBxZGlzYyBhZGQgZGV2
IHZpcmJyMCByb290IGhhbmRsZSAxOiBodGIgZGVmYXVsdCAyKSB1bmV4cGVjdGVkIGV4aXQg
c3RhdHVzIDI6IEVycm9yOiBTcGVjaWZpZWQgcWRpc2Mga2luZCBpcyB1bmtub3duLg0KDQoN
ClRoaXMgbG9va3MgbGlrZSBhIGtlcm5lbCBjb25maWd1cmF0aW9uIGlzc3VlIHRvIG1lLiBI
b3dldmVyLCB3aGVuIEkgdHJpZWQgdG8gbG9vayB0aHJvdWdoIHRoZSBRRU1VIG9yIGxpYnZp
cnQgZG9jdW1lbnRhdGlvbiwgSSBjb3VsZG4ndCBmaW5kIGFueSBkZXRhaWxlZCBkZXNjcmlw
dGlvbiBvZiB0aGUgcmVxdWlyZWQga2VybmVsIGNvbmZpZ3VyYXRpb24gb3B0aW9ucy4gQ291
bGQgeW91IHRlbGwgbWUgd2hlcmUgSSBjYW4gZmluZCB0aGlzIGluZm9ybWF0aW9uPw0KDQoN
ClRoYW5rcyBpbiBhZHZhbmNlIGZvciB5b3VyIGhlbHAuDQoNCg0KQmVzdCByZWdhcmRz

------=_NextPart_6B183B82_114D4EB8_21F14D1E
Content-Type: text/html;
	charset="ISO-8859-1"
Content-Transfer-Encoding: base64

PG1ldGEgaHR0cC1lcXVpdj0iQ29udGVudC1UeXBlIiBjb250ZW50PSJ0ZXh0L2h0bWw7IGNo
YXJzZXQ9R0IxODAzMCI+PGRpdj48ZGl2PkhpLDwvZGl2PjxkaXY+PGJyPjwvZGl2PjxkaXY+
SSdtIHJ1bm5pbmcgTGludXggb24gYSBrZXJuZWwgdGhhdCBJIGNvbmZpZ3VyZWQgbXlzZWxm
IHdpdGggYSBmYWlybHkgbWluaW1hbCBzZXR1cC4gV2hlbiBJIHJ1biB2aXJzaCBuZXQtc3Rh
cnQgZGVmYXVsdCBvbiB0aGlzIGtlcm5lbCwgSSBnZXQgdGhlIGZvbGxvd2luZyBlcnJvcjo8
L2Rpdj48ZGl2Pjxicj48L2Rpdj48ZGl2PmVycm9yOiBGYWlsZWQgdG8gc3RhcnQgbmV0d29y
ayBkZWZhdWx0PC9kaXY+PGRpdj5lcnJvcjogaW50ZXJuYWwgZXJyb3I6IENoaWxkIHByb2Nl
c3MgKHRjIHFkaXNjIGFkZCBkZXYgdmlyYnIwIHJvb3QgaGFuZGxlIDE6IGh0YiBkZWZhdWx0
IDIpIHVuZXhwZWN0ZWQgZXhpdCBzdGF0dXMgMjogRXJyb3I6IFNwZWNpZmllZCBxZGlzYyBr
aW5kIGlzIHVua25vd24uPC9kaXY+PGRpdj48YnI+PC9kaXY+PGRpdj5UaGlzIGxvb2tzIGxp
a2UgYSBrZXJuZWwgY29uZmlndXJhdGlvbiBpc3N1ZSB0byBtZS4gSG93ZXZlciwgd2hlbiBJ
IHRyaWVkIHRvIGxvb2sgdGhyb3VnaCB0aGUgUUVNVSBvciBsaWJ2aXJ0IGRvY3VtZW50YXRp
b24sIEkgY291bGRuJ3QgZmluZCBhbnkgZGV0YWlsZWQgZGVzY3JpcHRpb24gb2YgdGhlIHJl
cXVpcmVkIGtlcm5lbCBjb25maWd1cmF0aW9uIG9wdGlvbnMuIENvdWxkIHlvdSB0ZWxsIG1l
IHdoZXJlIEkgY2FuIGZpbmQgdGhpcyBpbmZvcm1hdGlvbj88L2Rpdj48ZGl2Pjxicj48L2Rp
dj48ZGl2PlRoYW5rcyBpbiBhZHZhbmNlIGZvciB5b3VyIGhlbHAuPC9kaXY+PGRpdj48YnI+
PC9kaXY+PGRpdj5CZXN0IHJlZ2FyZHM8L2Rpdj48L2Rpdj4=

------=_NextPart_6B183B82_114D4EB8_21F14D1E--


