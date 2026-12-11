Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F59606A680
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=bImBomyg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc170-0005Gw-SP; Fri, 11 Dec 2026 08:56:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <r.a.sattarov@yandex.ru>)
 id 1xbyCk-00030R-Bl
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:50:23 -0500
Received: from forward401d.mail.yandex.net ([178.154.239.222])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <r.a.sattarov@yandex.ru>)
 id 1xbyCh-0005XD-F9
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 05:50:22 -0500
Received: from mail-nwsmtp-mxback-production-main-62
 (mail-nwsmtp-mxback-production-main-62.yp-c.yandex.net)
 by forward401d.mail.yandex.net (postfix) with ESMTPS id 3373A80B04
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 13:50:13 +0300 (MSK)
Received: from mail.yandex.ru
 by mail-nwsmtp-mxback-production-main-62 with HTTPS id 7oRrsh2Wi8c0-LlLgylHi; 
 Fri, 11 Dec 2026 13:50:12 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1796986212; bh=FjvwuG0noqrD8NjgXL2/T5drij28tKS5kdVjTQRemrA=;
 h=Message-Id:Date:Subject:To:From;
 b=bImBomygOM6m5mDQFVLYMTKHiIVmoeTNJLPdizF6xeQTnezLiH/kFb0HT0iFQyduv
 Jgdap/ArTIS8oNrKTk4vgDXjBM8IEboh0j6RSt+icd+/HBa8AFwBaXPt9t2jW3QbGK
 eFKcNVOJD0jCMkVsYfiLAaw9+6dRC0SK/HfNxhgg=
Authentication-Results: mail-nwsmtp-mxback-production-main-62;
 dkim=pass header.i=@yandex.ru
Received: by mail-sendbernar-production-canary-16 with HTTPS id
 384297d99c0638d1f480bd1326ee07fe; Fri, 11 Dec 2026 13:50:12 +0300
From: =?utf-8?B?0KDQsNC80LjQu9GMINCh0LDRgtGC0LDRgNC+0LI=?=
 <r.a.sattarov@yandex.ru>
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Subject: fix (escc): use proper channel numbers on per-channel reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: Yamail
Date: Fri, 11 Dec 2026 13:50:12 +0300
Message-Id: <354631796983716@mail.yandex.ru>
Content-Type: multipart/mixed;
 boundary="----==--bound.854802.78d42f7a-b400-498d-9afb-4150264f3e55"
Received-SPF: pass client-ip=178.154.239.222;
 envelope-from=r.a.sattarov@yandex.ru; helo=forward401d.mail.yandex.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:56:19 -0500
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


------==--bound.854802.78d42f7a-b400-498d-9afb-4150264f3e55
Content-Transfer-Encoding: 8bit
Content-Type: text/html; charset=utf-8

<div><div>Hi!</div><div> </div><div>I think I’ve found a bug in the QEMU serial controller (escc.c) where the controller ports get swapped during a per-channel reset.<br /><br />This manifested in the fact that our bootloader was unable to output text to the serial port.<div>The sequence of its operation is as follows:</div><div>reset (channel A)</div><div>enable transmitter (channel A)</div><div>reset (channel B)</div><div>enable transmitter (channel B)<div>Due to the reset signals being mixed up, the operation proceeded as follows:</div><div>reset (channel B)</div><div>enable transmitter (channel A)</div><div>reset (channel A)</div><div>enable transmitter (channel B)<br /><br />In other words, the reset (channel A) turned off the transmitter — which had already been enabled — and no one re-enabled it afterward.<div>After the fix, the output appeared in the serial console.</div><br /><br />With best regards, Ramil Sattarov</div></div></div></div>
------==--bound.854802.78d42f7a-b400-498d-9afb-4150264f3e55
Content-Disposition: attachment;
	filename="fix-escc.patch"
Content-Transfer-Encoding: base64
Content-Type: text/x-diff;
	name="fix-escc.patch"

RnJvbSAzMGRjZDNlNTYyOTA1MGRmMzRkMzEwOGJjYzUyYTc0Y2YxYTc4ZmYyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBSYW1pbCBTYXR0YXJvdiA8ci5hLnNhdHRhcm92QHlhbmRleC5y
dT4KRGF0ZTogRnJpLCAxMSBEZWMgMjAyNiAxMzozNTo0OCArMDMwMApTdWJqZWN0OiBbUEFUQ0hd
IGh3L2NoYXIvZXNjYzogdXNlIHByb3BlciBjaGFubmVsIG51bWJlcnMgb24gcGVyLWNoYW5uZWwg
cmVzZXQKClNpZ25lZC1vZmYtYnk6IFJhbWlsIFNhdHRhcm92IDxyLmEuc2F0dGFyb3ZAeWFuZGV4
LnJ1PgotLS0KIGh3L2NoYXIvZXNjYy5jIHwgOCArKysrLS0tLQogMSBmaWxlIGNoYW5nZWQsIDQg
aW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9ody9jaGFyL2VzY2Mu
YyBiL2h3L2NoYXIvZXNjYy5jCmluZGV4IDdhYWU2MjdmYjQuLjAwNmM3OWZlYmYgMTAwNjQ0Ci0t
LSBhL2h3L2NoYXIvZXNjYy5jCisrKyBiL2h3L2NoYXIvZXNjYy5jCkBAIC02MjEsMTMgKzYyMSwx
MyBAQCBzdGF0aWMgdm9pZCBlc2NjX21lbV93cml0ZSh2b2lkICpvcGFxdWUsIGh3YWRkciBhZGRy
LAogICAgICAgICAgICAgZGVmYXVsdDoKICAgICAgICAgICAgICAgICBicmVhazsKICAgICAgICAg
ICAgIGNhc2UgTUlOVFJfUlNUX0I6Ci0gICAgICAgICAgICAgICAgdHJhY2VfZXNjY19zb2Z0X3Jl
c2V0X2NobihDSE5fQygmc2VyaWFsLT5jaG5bMF0pKTsKLSAgICAgICAgICAgICAgICBlc2NjX3Nv
ZnRfcmVzZXRfY2huKCZzZXJpYWwtPmNoblswXSk7Ci0gICAgICAgICAgICAgICAgcmV0dXJuOwot
ICAgICAgICAgICAgY2FzZSBNSU5UUl9SU1RfQToKICAgICAgICAgICAgICAgICB0cmFjZV9lc2Nj
X3NvZnRfcmVzZXRfY2huKENITl9DKCZzZXJpYWwtPmNoblsxXSkpOwogICAgICAgICAgICAgICAg
IGVzY2Nfc29mdF9yZXNldF9jaG4oJnNlcmlhbC0+Y2huWzFdKTsKICAgICAgICAgICAgICAgICBy
ZXR1cm47CisgICAgICAgICAgICBjYXNlIE1JTlRSX1JTVF9BOgorICAgICAgICAgICAgICAgIHRy
YWNlX2VzY2Nfc29mdF9yZXNldF9jaG4oQ0hOX0MoJnNlcmlhbC0+Y2huWzBdKSk7CisgICAgICAg
ICAgICAgICAgZXNjY19zb2Z0X3Jlc2V0X2Nobigmc2VyaWFsLT5jaG5bMF0pOworICAgICAgICAg
ICAgICAgIHJldHVybjsKICAgICAgICAgICAgIGNhc2UgTUlOVFJfUlNUX0FMTDoKICAgICAgICAg
ICAgICAgICB0cmFjZV9lc2NjX2hhcmRfcmVzZXQoKTsKICAgICAgICAgICAgICAgICBlc2NjX2hh
cmRfcmVzZXRfY2huKCZzZXJpYWwtPmNoblswXSk7Ci0tIAoyLjM5LjIKCg==
------==--bound.854802.78d42f7a-b400-498d-9afb-4150264f3e55--

