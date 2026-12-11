Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E76606A688
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=KoLW+xNZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc16v-00055W-Ba; Fri, 11 Dec 2026 08:56:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <r.a.sattarov@yandex.ru>)
 id 1xbyYU-000868-Eo
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:12:50 -0500
Received: from forward400d.mail.yandex.net ([178.154.239.223])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <r.a.sattarov@yandex.ru>)
 id 1xbyYR-00016j-Gm
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 06:12:49 -0500
Received: from mail-nwsmtp-mxback-production-main-18
 (mail-nwsmtp-mxback-production-main-18.yp-c.yandex.net)
 by forward400d.mail.yandex.net (postfix) with ESMTPS id 61047808D4
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 14:12:44 +0300 (MSK)
Received: from mail.yandex.ru
 by mail-nwsmtp-mxback-production-main-18 with HTTPS id fCScPQ8V0qM0-A3kgkOel; 
 Fri, 11 Dec 2026 14:12:44 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
 t=1796987564; bh=SlEDl2bLMk91ZmzLX7+NVBboD+W26sPl4o4J0FUpYZo=;
 h=Message-Id:Date:Subject:To:From;
 b=KoLW+xNZ+5vsrBHsrtvGf0T8De969EBM8tBa4QMg3sFDwKVkaW5v+Ua02v5ZbnaWP
 bxH4d2kabfVes8jx8EUnjbia7uV9eiw/Ty+j4+9Do4ALFTgz81SKBt1KsoBK+RSsC+
 HjmP0axA6o6D2hZwVgC98wW+NcBU+PpoJ+HVqWCE=
Authentication-Results: mail-nwsmtp-mxback-production-main-18;
 dkim=pass header.i=@yandex.ru
Received: by mail-sendbernar-production-main-22 with HTTPS id
 e120d72d8382024f25c9a9907976d64a; Fri, 11 Dec 2026 14:12:43 +0300
From: =?utf-8?B?0KDQsNC80LjQu9GMINCh0LDRgtGC0LDRgNC+0LI=?=
 <r.a.sattarov@yandex.ru>
To: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>
Subject: [PATCH] hw/char/escc: use proper channel numbers on per-channel reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: Yamail
Date: Fri, 11 Dec 2026 14:12:43 +0300
Message-Id: <483111796987287@mail.yandex.ru>
Content-Type: multipart/mixed;
 boundary="----==--bound.203670.b29025a1-3cde-4a7c-901a-f02f272e2db0"
Received-SPF: pass client-ip=178.154.239.223;
 envelope-from=r.a.sattarov@yandex.ru; helo=forward400d.mail.yandex.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:56:22 -0500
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


------==--bound.203670.b29025a1-3cde-4a7c-901a-f02f272e2db0
Content-Transfer-Encoding: base64
Content-Type: text/html; charset=utf-8

PGRpdj48ZGl2PjxkaXY+PGRpdj48ZGl2PkhpITwvZGl2PjxkaXY+wqA8L2Rpdj48ZGl2PkkgdGhp
bmsgSeKAmXZlIGZvdW5kIGEgYnVnIGluIHRoZSBRRU1VIHNlcmlhbCBjb250cm9sbGVyIChlc2Nj
LmMpIHdoZXJlIHRoZSBjb250cm9sbGVyIHBvcnRzIGdldCBzd2FwcGVkIGR1cmluZyBhIHBlci1j
aGFubmVsIHJlc2V0LjxiciAvPjxiciAvPlRoaXMgbWFuaWZlc3RlZCBpbiB0aGUgZmFjdCB0aGF0
IG91ciBib290bG9hZGVyIHdhcyB1bmFibGUgdG8gb3V0cHV0IHRleHQgdG8gdGhlIHNlcmlhbCBw
b3J0LjxkaXY+VGhlIHNlcXVlbmNlIG9mIGl0cyBvcGVyYXRpb24gaXMgYXMgZm9sbG93czo8L2Rp
dj48ZGl2PnJlc2V0IChjaGFubmVsIEEpPC9kaXY+PGRpdj5lbmFibGUgdHJhbnNtaXR0ZXIgKGNo
YW5uZWwgQSk8L2Rpdj48ZGl2PnJlc2V0IChjaGFubmVsIEIpPC9kaXY+PGRpdj5lbmFibGUgdHJh
bnNtaXR0ZXIgKGNoYW5uZWwgQik8ZGl2PkR1ZSB0byB0aGUgcmVzZXQgc2lnbmFscyBiZWluZyBt
aXhlZCB1cCwgdGhlIG9wZXJhdGlvbiBwcm9jZWVkZWQgYXMgZm9sbG93czo8L2Rpdj48ZGl2PnJl
c2V0IChjaGFubmVsIEIpPC9kaXY+PGRpdj5lbmFibGUgdHJhbnNtaXR0ZXIgKGNoYW5uZWwgQSk8
L2Rpdj48ZGl2PnJlc2V0IChjaGFubmVsIEEpPC9kaXY+PGRpdj5lbmFibGUgdHJhbnNtaXR0ZXIg
KGNoYW5uZWwgQik8YnIgLz48YnIgLz5JbiBvdGhlciB3b3JkcywgdGhlIHJlc2V0IChjaGFubmVs
IEEpIHR1cm5lZCBvZmYgdGhlIHRyYW5zbWl0dGVyIOKAlCB3aGljaCBoYWQgYWxyZWFkeSBiZWVu
IGVuYWJsZWQg4oCUIGFuZCBubyBvbmUgcmUtZW5hYmxlZCBpdCBhZnRlcndhcmQuPGRpdj5BZnRl
ciB0aGUgZml4LCB0aGUgb3V0cHV0IGFwcGVhcmVkIGluIHRoZSBzZXJpYWwgY29uc29sZS48YnIg
Lz7CoDwvZGl2PjxkaXY+wqBody9jaGFyL2VzY2MuYyB8IDggKysrKy0tLS08L2Rpdj48ZGl2PsKg
MSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSk8YnIgLz7CoDwv
ZGl2PjxkaXY+ZGlmZiAtLWdpdCBhL2h3L2NoYXIvZXNjYy5jIGIvaHcvY2hhci9lc2NjLmM8L2Rp
dj48ZGl2PmluZGV4IDdhYWU2MjdmYjQuLjAwNmM3OWZlYmYgMTAwNjQ0PC9kaXY+PGRpdj4tLS0g
YS9ody9jaGFyL2VzY2MuYzwvZGl2PjxkaXY+KysrIGIvaHcvY2hhci9lc2NjLmM8L2Rpdj48ZGl2
PkBAIC02MjEsMTMgKzYyMSwxMyBAQCBzdGF0aWMgdm9pZCBlc2NjX21lbV93cml0ZSh2b2lkICpv
cGFxdWUsIGh3YWRkciBhZGRyLDwvZGl2PjxkaXY+wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGRl
ZmF1bHQ6PC9kaXY+PGRpdj7CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBicmVhazs8
L2Rpdj48ZGl2PsKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBjYXNlIE1JTlRSX1JTVF9COjwvZGl2
PjxkaXY+LcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB0cmFjZV9lc2NjX3NvZnRfcmVz
ZXRfY2huKENITl9DKCZhbXA7c2VyaWFsLSZndDtjaG5bMF0pKTs8L2Rpdj48ZGl2Pi3CoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZXNjY19zb2Z0X3Jlc2V0X2NobigmYW1wO3NlcmlhbC0m
Z3Q7Y2huWzBdKTs8L2Rpdj48ZGl2Pi3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgcmV0
dXJuOzwvZGl2PjxkaXY+LcKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgY2FzZSBNSU5UUl9SU1RfQTo8
L2Rpdj48ZGl2PsKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHRyYWNlX2VzY2Nfc29m
dF9yZXNldF9jaG4oQ0hOX0MoJmFtcDtzZXJpYWwtJmd0O2NoblsxXSkpOzwvZGl2PjxkaXY+wqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgZXNjY19zb2Z0X3Jlc2V0X2NobigmYW1wO3Nl
cmlhbC0mZ3Q7Y2huWzFdKTs8L2Rpdj48ZGl2PsKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgIHJldHVybjs8L2Rpdj48ZGl2PivCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIGNhc2UgTUlOVFJf
UlNUX0E6PC9kaXY+PGRpdj4rwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHRyYWNlX2Vz
Y2Nfc29mdF9yZXNldF9jaG4oQ0hOX0MoJmFtcDtzZXJpYWwtJmd0O2NoblswXSkpOzwvZGl2Pjxk
aXY+K8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBlc2NjX3NvZnRfcmVzZXRfY2huKCZh
bXA7c2VyaWFsLSZndDtjaG5bMF0pOzwvZGl2PjxkaXY+K8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoCByZXR1cm47PC9kaXY+PGRpdj7CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgY2FzZSBN
SU5UUl9SU1RfQUxMOjwvZGl2PjxkaXY+wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAg
dHJhY2VfZXNjY19oYXJkX3Jlc2V0KCk7PC9kaXY+PGRpdj7CoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCBlc2NjX2hhcmRfcmVzZXRfY2huKCZhbXA7c2VyaWFsLSZndDtjaG5bMF0pOzwv
ZGl2PjxkaXY+LS08L2Rpdj48ZGl2PjIuMzkuMjxiciAvPjxiciAvPsKgPC9kaXY+V2l0aCBiZXN0
IHJlZ2FyZHM8YnIgLz5SYW1pbCBTYXR0YXJvdjwvZGl2PjwvZGl2PjwvZGl2PjwvZGl2PjwvZGl2
PjwvZGl2PjwvZGl2Pg==
------==--bound.203670.b29025a1-3cde-4a7c-901a-f02f272e2db0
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
------==--bound.203670.b29025a1-3cde-4a7c-901a-f02f272e2db0--

