Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACB5606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QJ0AMbPy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbdnZ-0006vo-U2; Thu, 10 Dec 2026 08:03:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <liguangshuo@mail.sdu.edu.cn>)
 id 1xbdlX-0004yW-3G
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:01:03 -0500
Received: from mail-m128209.netease.com ([103.209.128.209])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <liguangshuo@mail.sdu.edu.cn>)
 id 1xbdlU-00077v-Ii
 for qemu-devel@nongnu.org; Thu, 10 Dec 2026 08:00:54 -0500
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64
Message-ID: <AEYATACrLa2eLPHWNRNQnqpA.3.1796907219137.Hmail.202321181@mail.sdu.edu.cn>
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, 
 Alexandre Iooss <erdnaxe@crans.org>
Subject: =?UTF-8?B?UmU6UmU6IFtQQVRDSF0gdGVzdHMvdGNnL3BsdWdpbnM6IHN0ZWFsIGtleSBwb2ludGVyIG9uIGluc2VydCBpbiBpbnNuIHBsdWdpbg==?=
X-Priority: 3
X-Mailer: HMail Webmail Server V2.0 Copyright (c) 2016-163.com web
In-Reply-To: <6b8a1f16-aafe-49ff-b291-b170f9be6261@oss.qualcomm.com>
References: <20261208152708.3001091-1-liguangshuo@mail.sdu.edu.cn>
 <6b8a1f16-aafe-49ff-b291-b170f9be6261@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 202321181@mail.sdu.edu.cn( [101.76.249.61] ) by ajax-webmail (
 [127.0.0.1] ) ; Thu, 10 Dec 2026 20:53:39 +0800 (GMT+08:00)
From: =?UTF-8?B?5p2O5bm/56GV?= <liguangshuo@mail.sdu.edu.cn>
Date: Thu, 10 Dec 2026 20:53:39 +0800 (GMT+08:00)
X-HM-Tid: 0aa2600310dfd0cdkusy21ebf37c89ed
X-HM-MType: 1
X-HM-NTES-SC: AL0_4z5B86Wr4Tz9jdMF+bhXMVHpP02bZAKsMEiErRSAekjx+ys+KNZNl0PLwl
 f2MeqR5lbiqKsoq8sm3hZVy9q3VWoqfCrOnLy5DOKw9l/CPcH10qNcbZU1X12bEQHtSqjEifyI8z
 5S0WpNUOU9zX435NN+Dun013BJOm+HD5D6FKY=
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZT0hOVktCSkxOTB8dH05MSlYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQk
 lOS1VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
 b=QJ0AMbPyXU+lY4pPJMnom8efMLMP7f1hZnwdGUggnnRAeGZ+JGTY1kEkc+CxjNXPcss7P4Mu6m7CwijVDxw+MRxowynpIpiAg98FYcFxeZrJy9YXzRxEPn5nXiXJ06tFvE7WlDYzU21jXIQiBxHJO7218DimfGWxoTz0OEtNViE=;
 c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1; 
 bh=ulOQpIwopr4Y1nD1MbueDT98fPHTM6Asj2m/4RmMJyE=;
 h=date:mime-version:subject:message-id:from;
Received-SPF: pass client-ip=103.209.128.209;
 envelope-from=liguangshuo@mail.sdu.edu.cn; helo=mail-m128209.netease.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, MSGID_FROM_MTA_HEADER=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MSGID_FROM_MTA_HEADER,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgUGllcnJpY2ssCgpUaGFua3MgZm9yIHRoZSByZXZpZXchIAoKRnJvbTogUGllcnJpY2sgQm91
dmllciA8cGllcnJpY2suYm91dmllckBvc3MucXVhbGNvbW0uY29tPgpEYXRlOiAyMDI2LTEyLTA5
IDAxOjQ4OjIwClRvOiAgR3VhbmdzaHVvIExpIDxsaWd1YW5nc2h1b0BtYWlsLnNkdS5lZHUuY24+
LHFlbXUtZGV2ZWxAbm9uZ251Lm9yZwpDYzogICJBbGV4IEJlbm7DqWUiIDxhbGV4LmJlbm5lZUBs
aW5hcm8ub3JnPixBbGV4YW5kcmUgSW9vc3MgPGVyZG5heGVAY3JhbnMub3JnPgpTdWJqZWN0OiBS
ZTogW1BBVENIXSB0ZXN0cy90Y2cvcGx1Z2luczogc3RlYWwga2V5IHBvaW50ZXIgb24gaW5zZXJ0
IGluIGluc24gcGx1Z2luPkhpIEd1YW5nc2h1bywKPgo+T24gMTIvOC8yMDI2IDc6MjcgQU0sIEd1
YW5nc2h1byBMaSB3cm90ZToKPj4gSW4gZ2V0X2luc25fcmVjb3JkKCksICdzdHJfaGFzaCcgaXMg
ZGVjbGFyZWQgd2l0aCBnX2F1dG9mcmVlIGFuZCBwYXNzZWQKPj4gZGlyZWN0bHkgYXMgdGhlIGtl
eSB0byBnX2hhc2hfdGFibGVfaW5zZXJ0KG1hdGNoX2luc25fcmVjb3JkcywgLi4uKSwKPj4gd2hl
cmUgJ21hdGNoX2luc25fcmVjb3Jkcycgc3RvcmVzIHRoZSByYXcga2V5IHBvaW50ZXIgd2l0aG91
dCBjb3B5aW5nCj4+IGl0LiBXaGVuIGdldF9pbnNuX3JlY29yZCgpIHJldHVybnMsIGdfYXV0b2Zy
ZWUgZnJlZXMgJ3N0cl9oYXNoJywgbGVhdmluZwo+PiBhIGRhbmdsaW5nIGtleSBwb2ludGVyIGlu
ICdtYXRjaF9pbnNuX3JlY29yZHMnIGZvciBzdWJzZXF1ZW50IGxvb2t1cHMuCj4+IAo+PiBVc2Ug
Z19zdGVhbF9wb2ludGVyKCZzdHJfaGFzaCkgd2hlbiBpbnNlcnRpbmcgYSBuZXcgcmVjb3JkIHNv
IHRoZSBrZXkKPj4gcmVtYWlucyB2YWxpZCBpbiAnbWF0Y2hfaW5zbl9yZWNvcmRzJywgd2hpbGUg
Y2FjaGUgaGl0cyBzdGlsbCBmcmVlIHRoZQo+PiB0ZW1wb3JhcnkgbG9va3VwIHN0cmluZyBvbiBz
Y29wZSBleGl0Lgo+PiAKPj4gRml4ZXM6IGVlMzg3OGJkYTEwNSAoInRlc3QvcGx1Z2luczogcHJl
c2VydmUgdGhlIGluc3RydWN0aW9uIHJlY29yZCBvdmVyIHRyYW5zbGF0aW9ucyIpCj4+IFNpZ25l
ZC1vZmYtYnk6IEd1YW5nc2h1byBMaSA8bGlndWFuZ3NodW9AbWFpbC5zZHUuZWR1LmNuPgo+PiAt
LS0KPj4gIHRlc3RzL3RjZy9wbHVnaW5zL2luc24uYyB8IDMgKystCj4+ICAxIGZpbGUgY2hhbmdl
ZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4+IAo+PiBkaWZmIC0tZ2l0IGEvdGVz
dHMvdGNnL3BsdWdpbnMvaW5zbi5jIGIvdGVzdHMvdGNnL3BsdWdpbnMvaW5zbi5jCj4+IGluZGV4
IDRhYjMwZDZkZjguLmRmMDAxYmZlNzMgMTAwNjQ0Cj4+IC0tLSBhL3Rlc3RzL3RjZy9wbHVnaW5z
L2luc24uYwo+PiArKysgYi90ZXN0cy90Y2cvcGx1Z2lucy9pbnNuLmMKPj4gQEAgLTY5LDcgKzY5
LDggQEAgc3RhdGljIEluc3RydWN0aW9uICogZ2V0X2luc25fcmVjb3JkKGNvbnN0IGNoYXIgKmRp
c2FzLCB1aW50NjRfdCB2YWRkciwgTWF0Y2ggKm0KPj4gICAgICAgICAgcmVjb3JkLT52YWRkciA9
IHZhZGRyOwo+PiAgICAgICAgICByZWNvcmQtPm1hdGNoID0gbTsKPj4gIAo+PiAtICAgICAgICBn
X2hhc2hfdGFibGVfaW5zZXJ0KG1hdGNoX2luc25fcmVjb3Jkcywgc3RyX2hhc2gsIHJlY29yZCk7
Cj4+ICsgICAgICAgIGdfaGFzaF90YWJsZV9pbnNlcnQobWF0Y2hfaW5zbl9yZWNvcmRzLAo+PiAr
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIGdfc3RlYWxfcG9pbnRlcigmc3RyX2hhc2gpLCBy
ZWNvcmQpOwo+PiAgCj4+ICAgICAgICAgIGdfc3RyaW5nX3ByZXBlbmQodHMsICJDcmVhdGVkIHJl
Y29yZCBmb3I6ICIpOwo+PiAgICAgICAgICBnX3N0cmluZ19hcHBlbmQodHMsICJcbiIpOwo+Cj5U
aGF0J3MgYSBnb29kIGNhdGNoIHRoYW5rcy4KPgo+Q291bGQgeW91IGFsc28gYWRkIGEgbWF0Y2hp
bmcgZnJlZSBmb3IgdGhvc2Uga2V5cyBpbjoKPi0gYSBuZXcgY2FsbGJhY2sgcmVnaXN0ZXJlZCB3
aXRoIHFlbXVfcGx1Z2luX3JlZ2lzdGVyX2ZsdXNoX2NiCj4tIHBsdWdpbl9leGl0Cj5zbyB0aGV5
IGRvIG5vdCBsZWFrPwo+Cj5UaGFua3MsCj5QaWVycmljawo+CgpJIGhhdmUgc2VudCBhIHYyIHBh
dGNoIHRoYXQgaW5pdGlhbGl6ZXMKbWF0Y2hfaW5zbl9yZWNvcmRzIHdpdGgga2V5L3ZhbHVlIGRl
c3Ryb3kgY2FsbGJhY2tzIGFuZCBmcmVlcyB0aGUKZW50cmllcyBpbiBib3RoIGEgZmx1c2ggY2Fs
bGJhY2sgKHFlbXVfcGx1Z2luX3JlZ2lzdGVyX2ZsdXNoX2NiKSBhbmQKcGx1Z2luX2V4aXQoKS4K
CkJlc3QgcmVnYXJkcywKR3VhbmdzaHVvCg==

