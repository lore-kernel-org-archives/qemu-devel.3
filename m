Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E14C606A31D
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 02:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L1tR+OPA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fUh00fGW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeNgo-00038K-S4; Thu, 17 Dec 2026 21:27:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xeNgj-00037q-GT
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 21:27:17 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xeNgh-0003Pi-95
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 21:27:17 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHNtsNZ1821390
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 02:27:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=M9cel989YaawYifKYslqm2
 OT/QxCFWbRjGeyk0PpAks=; b=L1tR+OPA1XYjmUAvnOwNYhYefq33MR6QyybR4C
 MYWoEQqRm07KalCeBYeHmw+UFI0kD+sN0qG8Zwtqv7j55XtniGrZyAinT/4r2t88
 TqPTiextkaYf8C1VkQdt7oGQP56HGsL+ULYMOKFqo90Z0kIaxuueZrO+2EIPThNU
 TmzmUD0Xs9OUjOI/kakzSSZeBRBiGef7D80wVH0dZpOO/XMPbWiNvltkQ+FkIUEI
 EtdoJfVhjEPf8GLxm+aPZlPSJb+TQADudUAtT9oNKwyu3dXbR8LMPwaUPkj7uaJz
 h2G/joXgM1H3uQmQEEo7CBs6vRRg0GnNQQ6wMTEGor54LWng==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s3mqb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 02:27:11 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-38a4824d836so3566339eec.1
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 18:27:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797560831; x=1798165631; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=M9cel989YaawYifKYslqm2OT/QxCFWbRjGeyk0PpAks=;
 b=fUh00fGWD68YHob/1DLSRQGNvY/DBqwq8BLBpl/vaUJgbEBfJ2rneP4fp4da4KYA1p
 hsOraPXlAaE05QgCGoE/9u4TPSAyXb5qgB0UA7A60veNEVQO80JcIVWdU+oLK+DXcq/t
 jXxVt5KKGNyxzVXkKxX7LJPuVlHTp/NmFNtQIVWr7NLLYIWpg0yB4bWSPkORv4st887X
 O6xhlz6ovSnqPYt+98irn3kXaUJMV/IEbDLBlUq//bs2GG2ThE79yQ4ADvrpE/nfYI9O
 lnvixI/7cM5dYJpGZXXHmIdRk1YiNtiwhr2IQn2MBTMxt4w6csLRg1LRl+ML5p+QhMmO
 Nnrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797560831; x=1798165631;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=M9cel989YaawYifKYslqm2OT/QxCFWbRjGeyk0PpAks=;
 b=HeWb/CRTjQDK8vN5/PWKOHx8thywA5P2Xzt301MgUDEy4r763UqJrdENKtgPbQE/S9
 tLpC9K83rmVxrgqU13C6ruoV0Fu/zmVmE0rnnNGhc/QHayI6LDUwTi0m9ae+3s4cqORy
 PD/NYobZT19hgmMXrqZPNf+wdnUJgv698BPAI5Hh1sJ4bGVuADcvK1n3ADYWG2GLBjaE
 1TMM7zH/jko8KH5K5frUfDIyXQbig0W5Q1gOYqH11XFTXHfqjNXZXYEEfxlJpjw1iny1
 GOJCnHoluYC1CyyoQduS1ZBbdAAtFk6RfmtB9AIRMod7W/jM+vE8c86EBidcejic1CBq
 5GRQ==
X-Gm-Message-State: AB4q+uHas+a0ACg2DePEgP8fAHYQQU9AxSJ1VQv7GGu0EVjEdHvY2w3t
 IMwOxFNrbYzmCxZLxd8s1lNhhSNOqwFVH5aogFD882rHTYiS+jV+hmPejOBvup4PQjCoogsdbnU
 BMwUWQGbwwKjzioxbxOU/UGZaL6Ny4Z5qxmqidLIMrfQwCceejexoS/isDzWAKk59fg==
X-Gm-Gg: AZFdTZfFQXh3fFn2G4JTKDBcLJv2EuHS2dz5fRucvH8Z3VeePEhwGdDbJl2aIX64hLy
 7fW/GpJJ8KeePoiWZoT9eqHefasAUoWgHHDbb14b0lg2CcND7ivk5HsZUEmlZ1oHwZQkDhJNcLp
 64SgkplCaSnLJxMDv7jy+8wi2B/Q+Js8TeMy+sZnQxYoXQLU7C+Ym4EXRihwpYf5GlwVr8dQaC9
 BYiLlrFu5Q22gf05bzYbP/OoCKJZbRDx7qoO07TLdmtzFueAQ0ufap6caZRSxKTPiudNQwnmDAD
 xGbyrat6olKagDjvxVW44mezDjxTEoYQi/NdWQ3zwGCdgUUsyds9wFW1AHY0p2Lq+VH+tfl1tg3
 MGLp6Gbyb72IysxXIrRegWxSZv6PNXzkMxbJHW6Xv0cRgBPfZZe44uZ0lonqav3wAGHLKsx7NTy
 JRXj/u+RBYsxNWtJXAGXs7nEs5ovl+abtt
X-Received: by 2002:a05:7300:7c02:b0:386:a915:8b97 with SMTP id
 5a478bee46e88-38a7264e9fdmr4975091eec.27.1797560830565; 
 Thu, 17 Dec 2026 18:27:10 -0800 (PST)
X-Received: by 2002:a05:7300:7c02:b0:386:a915:8b97 with SMTP id
 5a478bee46e88-38a7264e9fdmr4975055eec.27.1797560829974; 
 Thu, 17 Dec 2026 18:27:09 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a684182a8sm11221566eec.25.2026.12.17.18.27.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 18:27:09 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, philmd@oss.qualcomm.com,
 Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Fabiano Rosas <farosas@suse.de>
Subject: [PATCH 00/12] hw/char: Add QUP GENI, UART
Date: Thu, 17 Dec 2026 18:26:55 -0800
Message-Id: <20261218022707.3571607-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: jJ0heTBMIPKEZuCx6KE2e9Xkc3MzZiAG
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b2499ff cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=RSIeig5gWGG5q2pj_1cA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: jJ0heTBMIPKEZuCx6KE2e9Xkc3MzZiAG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAwOSBTYWx0ZWRfX0B9a4/tRaXFT
 RWQveZbsoAJWV4b+2leA2nbTI3/8GopI5xd2jPF7SCJGZv7KlELmxPe3Hq+Mhyq9kn1mTi5ubXO
 62JLW9cufMyot75XeY1jaXTPPB1RHeJTSkWbBePWSFLay229BBoFOC2vRuN5UzmynupdvO8gUHr
 6DdH0HuJZL/mgMjFruEO6sz543oov1St+NCCH0f3v8POQTK508lYGqjPaviubh1aXRQaX+FkTCg
 u8WKAims2TnCVIBA/qlA/+flBiFVSsXB/pinTJlZizkxobcBV4fmI9iQVkb1q0YSh3g0JcpNAid
 ixlRHb8YOgCnLMKiTNK7yhZPXB2AO5y5+sQLiF81baogBUoKfjg5sihENBmK4Vgl+su180gdLiZ
 xbDBAV/bPycrCq7aroULg4n8WF0X0h3n6qzJAY7uvaxJU8NIWUUwaO9Oa61zuGoG2yyMUPihnZJ
 I/0ozUY/HPgwOZcCk6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAwOSBTYWx0ZWRfX2AsLDXmFSZVI
 YhkR9s1cd1K3/xZ5iSI6tU43KIiS+DfZ0zM95xG+xwYdeqZ8RKz6YMTE83dgv4nNu8yfK2k3Np/
 NnonZFu8iR5M1ybipnm6vpyk4k7jKVo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180009
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QWRkIHRoZSBRVVAgKyBHRU5JIHVhcnQgZGV2aWNlIG1vZGVscy4gIFRoZSBRVVAgaXMgYSAiVW5p
dmVyc2FsIFBlcmlwaGVyYWwiCnByZXNlbnQgb24gUXVhbGNvbW0gU29Dcywgd2l0aCBjb25uZWN0
aW9ucyBmb3IgU1BJLCBVQVJULCBJMkMsIEkzQy4gIEZvcgpub3cgd2UncmUgb25seSBpbnRlcmVz
dGVkIGluIFVBUlQuCgpTdGFydGVkIGEgbmV3IHNlcmllcywgaW1wbGVtZW50aW5nIHRoZSBkZXZp
Y2VzIGluIEMgaW5zdGVhZC4gIEFmdGVyIHRoaXMKbGFuZHMsIHdlJ2xsIHJldmlzaXQgdGhlIFJ1
c3QgdmVyc2lvbiBhcyBhIGZvbGxvdyBvbiB0byB1c2Ugd2hlbiBhdmFpbGFibGUuCgpub3QtdjEt
YnV0LXJlbGF0ZWQ6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3FlbXUtZGV2ZWwvMjAyNjEwMjcx
ODM4MjMuMzgzODA2LTEtYnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tLwoKQnJpYW4gQ2FpbiAo
MTIpOgogIGh3L21pc2M6IGFkZCB0aGUgUVVQIHdyYXBwZXIgZGV2aWNlCiAgaHcvbWlzYzogYWRk
IHRoZSBRVVAgR0VOSSBzZXJpYWwgZW5naW5lCiAgaHcvY2hhci9xdXAtZ2VuaS11YXJ0OiBhZGQg
UElPIHRyYW5zbWl0CiAgaHcvY2hhci9xdXAtZ2VuaS11YXJ0OiBhZGQgUElPIHJlY2VpdmUKICBo
dy9jaGFyL3F1cC1nZW5pLXVhcnQ6IGFkZCBVQVJUIGxvb3BiYWNrCiAgaHcvbWlzYy9xdXAtZ2Vu
aS1zZTogYWRkIFJYIERNQQogIGh3L21pc2MvcXVwLWdlbmktc2U6IGFkZCBUWCBETUEKICBody9t
aXNjL3F1cC1nZW5pLXNlOiBhZGQgY29tbWFuZCBhYm9ydCwgY2FuY2VsCiAgaHcvbWlzYy9xdXAt
Z2VuaS1zZTogYWRkIG1pZ3JhdGlvbiBzdXBwb3J0CiAgaHcvaGV4YWdvbjogYWRkIGEgUVVQIEdF
TkkgVUFSVCB0byB2aXJ0CiAgdGVzdHMvcXRlc3Q6IGFkZCBRVVAgR0VOSSBVQVJUIHRlc3RzCiAg
aHcvaGV4YWdvbjogYWRkIFFVUCBHRU5JIFVBUlRzIHRvIHRoZSBEU1BzCgogTUFJTlRBSU5FUlMg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDcgKwogZG9jcy9zeXN0ZW0vaGV4YWdvbi9i
b290LnJzdCAgICAgICAgICAgfCAgIDYgKwogZG9jcy9zeXN0ZW0vdGFyZ2V0LWhleGFnb24ucnN0
ICAgICAgICAgfCAgMTQgKwogaW5jbHVkZS9ody9oZXhhZ29uL2hleC1ib2FyZC5oICAgICAgICAg
fCAgIDQgKwogaW5jbHVkZS9ody9oZXhhZ29uL3Fjb21fZHNwLmggICAgICAgICAgfCAgMTQgKy0K
IGluY2x1ZGUvaHcvbWlzYy9xdXAtZ2VuaS1zZS1pbnRlcm5hbC5oIHwgMjkwICsrKysrKysKIGlu
Y2x1ZGUvaHcvbWlzYy9xdXAtZ2VuaS1zZS5oICAgICAgICAgIHwgIDE2ICsKIGluY2x1ZGUvaHcv
bWlzYy9xdXAtd3JhcHBlci5oICAgICAgICAgIHwgIDI3ICsKIHRlc3RzL3F0ZXN0L3F1cC1nZW5p
LXNlLXJlZ3MuaCAgICAgICAgIHwgIDczICsrCiBody9jaGFyL3F1cC1nZW5pLXVhcnQuYyAgICAg
ICAgICAgICAgICB8IDc0MSArKysrKysrKysrKysrKysrKysKIGh3L2hleGFnb24vaGV4LWJvYXJk
LmMgICAgICAgICAgICAgICAgIHwgICA2ICstCiBody9oZXhhZ29uL3Fjb21fZHNwLmMgICAgICAg
ICAgICAgICAgICB8ICA0MCArLQogaHcvaGV4YWdvbi9zYTg3NzVwX2Nkc3AuYyAgICAgICAgICAg
ICAgfCAgIDggKy0KIGh3L2hleGFnb24vc2E4Nzk3cF9uc3AwLmMgICAgICAgICAgICAgIHwgIDE0
ICstCiBody9oZXhhZ29uL3NjODQ4MHhwX25zcDAuYyAgICAgICAgICAgICB8ICAxMCArLQogaHcv
aGV4YWdvbi9zbTg5NzVfbnNwLmMgICAgICAgICAgICAgICAgfCAgMTIgKy0KIGh3L2hleGFnb24v
dmlydC5jICAgICAgICAgICAgICAgICAgICAgIHwgMTA5ICsrKwogaHcvbWlzYy9xdXAtZ2VuaS1z
ZS5jICAgICAgICAgICAgICAgICAgfCA3MjAgKysrKysrKysrKysrKysrKysrCiBody9taXNjL3F1
cC13cmFwcGVyLmMgICAgICAgICAgICAgICAgICB8ICA4MSArKwogdGVzdHMvcXRlc3QvcWNvbS1k
c3AtdGVzdC5jICAgICAgICAgICAgfCAgOTkgKystCiB0ZXN0cy9xdGVzdC9xdXAtZ2VuaS11YXJ0
LXRlc3QuYyAgICAgICB8IDk5NyArKysrKysrKysrKysrKysrKysrKysrKysrCiBody9jaGFyL21l
c29uLmJ1aWxkICAgICAgICAgICAgICAgICAgICB8ICAgMSArCiBody9oZXhhZ29uL0tjb25maWcg
ICAgICAgICAgICAgICAgICAgICB8ICAgMyArCiBody9taXNjL0tjb25maWcgICAgICAgICAgICAg
ICAgICAgICAgICB8ICAgNiArCiBody9taXNjL21lc29uLmJ1aWxkICAgICAgICAgICAgICAgICAg
ICB8ICAgNCArCiB0ZXN0cy9xdGVzdC9tZXNvbi5idWlsZCAgICAgICAgICAgICAgICB8ICAgNCAr
LQogMjYgZmlsZXMgY2hhbmdlZCwgMzI2OSBpbnNlcnRpb25zKCspLCAzNyBkZWxldGlvbnMoLSkK
IGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2h3L21pc2MvcXVwLWdlbmktc2UtaW50ZXJuYWwu
aAogY3JlYXRlIG1vZGUgMTAwNjQ0IGluY2x1ZGUvaHcvbWlzYy9xdXAtZ2VuaS1zZS5oCiBjcmVh
dGUgbW9kZSAxMDA2NDQgaW5jbHVkZS9ody9taXNjL3F1cC13cmFwcGVyLmgKIGNyZWF0ZSBtb2Rl
IDEwMDY0NCB0ZXN0cy9xdGVzdC9xdXAtZ2VuaS1zZS1yZWdzLmgKIGNyZWF0ZSBtb2RlIDEwMDY0
NCBody9jaGFyL3F1cC1nZW5pLXVhcnQuYwogY3JlYXRlIG1vZGUgMTAwNjQ0IGh3L21pc2MvcXVw
LWdlbmktc2UuYwogY3JlYXRlIG1vZGUgMTAwNjQ0IGh3L21pc2MvcXVwLXdyYXBwZXIuYwogY3Jl
YXRlIG1vZGUgMTAwNjQ0IHRlc3RzL3F0ZXN0L3F1cC1nZW5pLXVhcnQtdGVzdC5jCgotLSAKMi4z
NC4xCgo=

