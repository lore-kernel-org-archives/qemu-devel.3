Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7854B606A331
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 02:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Inl5IDI4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eRIrH5fa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeNgp-00038n-Gm; Thu, 17 Dec 2026 21:27:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xeNgj-00037r-JK
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 21:27:18 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xeNgh-0003Pu-96
 for qemu-devel@nongnu.org; Thu, 17 Dec 2026 21:27:17 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BHNuPHR814027
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 02:27:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rGUA8LHLEfeSeHOxLTARIGEy5MptX2AjMPf9M2KpG6I=; b=Inl5IDI4BtHvRE5q
 T0SToE6QELCqX9FZXZHLKIANQCjlXf/4FxuR+5hMGyXNoQx23PNgo2f/O69KRjUV
 NnuKuaLcP1P1aX+UcnkJTVYDvReORIkLy+/Y/0duwYQcJNYxVAkgylF8AQXKVk1K
 q13ZkVQuFwS6yj1Ux7/O/LHpLiGSx8ulRmenklfOOTxgswkd+M0bTjXT0KZLbT+3
 t/SZzdjPOAfrFE9iNedrMBn5CD9tgd5DXD3pyuJT3O69nUaqWVkstbw/AO9ERq8n
 mJ/vjC6OVUcsytOa6OxXRSaf01MUkuf2iwDQ1Ul9pGrGhxosJJNrWBiHBszs5CX6
 9fZHKw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6aqfe-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 18 Dec 2026 02:27:13 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386a65fca25so1754408eec.0
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 18:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797560832; x=1798165632; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rGUA8LHLEfeSeHOxLTARIGEy5MptX2AjMPf9M2KpG6I=;
 b=eRIrH5faWty8oSfXwX4VxzpFn9LohK2kqlx7LmouLzCYUpky4oTGtxizU2RQtz6261
 0JTWyGbCv0vsSZXG+s2+DGdg5V+QEPMuSbrMWkI1JYMSZAkB4cTU2HLhlhpjAD7pY1RT
 u0tTd+j/8EjOjCJImgM8kUwf5qxCLxffiTsmwr/lVgKnjwdynwxsgRIDd+XRQT+9J7JP
 8UosD2Is28kwxTdvAjFpb9uxKYdaQ47hqISS9FXNoPqJKJeacrf7gSQPNcuWV33cznZX
 yZ+oqisEh7xdB0ON1vuNrga42b+5Ppso5oxCM8zG9wTiLeidLmtybFFPrXBuPPkTAW6r
 P/Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797560832; x=1798165632;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rGUA8LHLEfeSeHOxLTARIGEy5MptX2AjMPf9M2KpG6I=;
 b=qO5kJY5E2C1jTKC/DxsJstShwDNfw3C5CIwX4ee/fPb/7qgZNVr/8kF9o9aIAvJ7rn
 MHRSezV13H6y5Wse+O3RTH3VuzlwB5EMeTnzzFGzhMSKSAFg0nSo25jrD58lPh/RXZxZ
 W5vpwCZvYAHzFey+3of0OQKOmGdPiWcr9khCly6rldRq/b71mo3zwpBrwFGaE42gdLTy
 fS4Mf3YdZVhxE29/8XEvjUc5N/mRIloxOgzrCcIoP4ZpbRHxivzj8uVmFMdoNigwd+WQ
 ehIRl2TvV6OvF/e2QJ/vxOUXByN1NQS1hvkoFmShSds8Jb3dSUFiMlvWIgIMFX85e9xQ
 x+mg==
X-Gm-Message-State: AB4q+uFi/VJcIQcl0v97/SBdQNDRsUg4j6LxcX6o3/AU+l7oqFuksGDB
 3BdE0BsYOA3QbzGiCGdUXDS0BBd5XQUL7SMvIkoHEVpE10EC2IBkp/ChIrHTMuUEhsA5BJmByo6
 RwpbKzjLOLwq9F7aw/IC7M1ywnnpIwmTj17CUzpt+3MfWzToX0A5QzS1tWjD0nbOcmw==
X-Gm-Gg: AZFdTZdhoZ8tOEmx0KS084vKGY41sf48eVd1KtMdGi7P/RWxW00Gkh6TmV3NpX4Eah2
 N6uE3Sf1hOQ9NMptkCny4FUWFN7cqsSmOSV9gKZ/9oBhXQAGDqRJbXjmMX4sapheZs0fcFg21L8
 URZzULPpyAZ9esaDF08yFQWReOcRwQAFCsF+rSr3ZhEXdhqRWu3j9Emg/lb2KVmY5x0yHkFhrDt
 vTx1qo82OOsSwGpLbraKKoU0B2v5byb8R30pKQ+8bFMwgdGojDp6lBc0Gq6MyEE1WRHD+LvElw7
 RvF8haI11wZtTMGRechCdLwVmukG9MAldrHP4thisp7NBfiedfBwJZg8K7Npl6+f1wvZwR7rbBH
 stZJk4Eb4olRT1V1bk33+FtS65vplgUX8mpRiWqI31lqzOgcZmUFRqCkkBoNQuay3XW+g7GQiB4
 0b9n/y28M7CYA0mmKHsdOBwLMnnm0dc+Ff
X-Received: by 2002:a05:7301:5f13:b0:38a:3cd6:10f7 with SMTP id
 5a478bee46e88-38a721ec76bmr4687703eec.4.1797560832173; 
 Thu, 17 Dec 2026 18:27:12 -0800 (PST)
X-Received: by 2002:a05:7301:5f13:b0:38a:3cd6:10f7 with SMTP id
 5a478bee46e88-38a721ec76bmr4687674eec.4.1797560831671; 
 Thu, 17 Dec 2026 18:27:11 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a684182a8sm11221566eec.25.2026.12.17.18.27.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 18:27:10 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, philmd@oss.qualcomm.com,
 Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Fabiano Rosas <farosas@suse.de>
Subject: [PATCH 01/12] hw/misc: add the QUP wrapper device
Date: Thu, 17 Dec 2026 18:26:56 -0800
Message-Id: <20261218022707.3571607-2-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218022707.3571607-1-brian.cain@oss.qualcomm.com>
References: <20261218022707.3571607-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAwOSBTYWx0ZWRfX2ULAuPn5dIW5
 yI226ln87Gdzp6i4Zgsga3J3uSB5plZVVs2lw0JHb2ah/RYXgQHYZ6ktAgdA8kARrPnA6oqjymz
 wjhE1+KUMS+tJGQ+4VGHurmnPJL85JIuv2ge5ZjST+EwNnp9bV6slzB8aONG+d7U1KFFKhC+N3n
 7MCo4ZluwN/NBF874UYQMrF/da325Qs9KVFuEEVLOJgoBooy/tooWfJxQmXVzmN9qtPvhVLUwcr
 vUO6ADrgXG9uGI06eC3Hnd4HhbJ//TrE4M1AoC8r7MbAA8r/B6I9sF+6C9qNUiMzPw1o67gM73/
 r12K1vxqwxwXhHI2JvNFrlPAlYBtauDo0tzB56LOAA74vOYP57VK0VcGKktqCbF3Lf0SpKxnTlw
 8TKDkXu7ptrUeveUSH/dAuoEE90wBlo6ZENKEra/9475HZSCU5Llg+PlFLwgtnt4+msg9b9MuKR
 5/qZ0xFWZqJ5mOgzFHg==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b249a01 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=on93b_e_6HRidAT2x5kA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAwOSBTYWx0ZWRfX9snWbjwKMpGz
 PBv+uv/wlxhm3pr/20vTk6/kV/9kVwKnTbrL2v1JOfbbfFXCeY9fjp9pQd62KjipMKG8bmBQoEr
 m7zd1O6jM8987jldkfNPtUJcoM5rxRE=
X-Proofpoint-ORIG-GUID: 3kbGlw2BG-nUCCuRdixbB9-VrveWLXCn
X-Proofpoint-GUID: 3kbGlw2BG-nUCCuRdixbB9-VrveWLXCn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIExpbnV4IHFjb21fZ2VuaV9zZXJpYWwgZHJpdmVyIGV4cGVjdHMgYSBHRU5JIFVBUlQgdG8g
YmUgYSBjaGlsZCBvZgphIFFVUCB3cmFwcGVyLgoKU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8
YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIE1BSU5UQUlORVJTICAgICAgICAgICAg
ICAgICAgIHwgIDIgKwogaW5jbHVkZS9ody9taXNjL3F1cC13cmFwcGVyLmggfCAyNyArKysrKysr
KysrKysKIGh3L21pc2MvcXVwLXdyYXBwZXIuYyAgICAgICAgIHwgODEgKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysKIGh3L21pc2MvS2NvbmZpZyAgICAgICAgICAgICAgIHwgIDMg
KysKIGh3L21pc2MvbWVzb24uYnVpbGQgICAgICAgICAgIHwgIDMgKysKIDUgZmlsZXMgY2hhbmdl
ZCwgMTE2IGluc2VydGlvbnMoKykKIGNyZWF0ZSBtb2RlIDEwMDY0NCBpbmNsdWRlL2h3L21pc2Mv
cXVwLXdyYXBwZXIuaAogY3JlYXRlIG1vZGUgMTAwNjQ0IGh3L21pc2MvcXVwLXdyYXBwZXIuYwoK
ZGlmZiAtLWdpdCBhL01BSU5UQUlORVJTIGIvTUFJTlRBSU5FUlMKaW5kZXggZTM1YzhkODY1YTAu
LmNkNzExYmM2YWJmIDEwMDY0NAotLS0gYS9NQUlOVEFJTkVSUworKysgYi9NQUlOVEFJTkVSUwpA
QCAtMTM4OCw4ICsxMzg4LDEwIEBAIFI6IFBpZXJyaWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJvdXZp
ZXJAb3NzLnF1YWxjb21tLmNvbT4KIFM6IFN1cHBvcnRlZAogRjogaHcvaGV4YWdvbi8KIEY6IGh3
L21pc2MvcWNvbS1xZHNwNnNzLWNsay5jCitGOiBody9taXNjL3F1cC13cmFwcGVyLmMKIEY6IGlu
Y2x1ZGUvaHcvaGV4YWdvbi8KIEY6IGluY2x1ZGUvaHcvbWlzYy9xY29tLXFkc3A2c3MtY2xrLmgK
K0Y6IGluY2x1ZGUvaHcvbWlzYy9xdXAtd3JhcHBlci5oCiBGOiBjb25maWdzL2RldmljZXMvaGV4
YWdvbi1zb2Z0bW11L2RlZmF1bHQubWFrCiBGOiBkb2NzL3N5c3RlbS9oZXhhZ29uLwogRjogdGVz
dHMvZnVuY3Rpb25hbC9oZXhhZ29uLwpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ody9taXNjL3F1cC13
cmFwcGVyLmggYi9pbmNsdWRlL2h3L21pc2MvcXVwLXdyYXBwZXIuaApuZXcgZmlsZSBtb2RlIDEw
MDY0NAppbmRleCAwMDAwMDAwMDAwMC4uNjE4MDA5MmI3OTkKLS0tIC9kZXYvbnVsbAorKysgYi9p
bmNsdWRlL2h3L21pc2MvcXVwLXdyYXBwZXIuaApAQCAtMCwwICsxLDI3IEBACisvKgorICogUVVQ
IHdyYXBwZXIgKEdFTkkgU0UgUVVQKSBkZXZpY2UKKyAqCisgKiBDb3B5cmlnaHQgKGMpIFF1YWxj
b21tIFRlY2hub2xvZ2llcywgSW5jLiBhbmQvb3IgaXRzIHN1YnNpZGlhcmllcy4KKyAqIFNQRFgt
TGljZW5zZS1JZGVudGlmaWVyOiBHUEwtMi4wLW9yLWxhdGVyCisgKi8KKworI2lmbmRlZiBIV19N
SVNDX1FVUF9XUkFQUEVSX0gKKyNkZWZpbmUgSFdfTUlTQ19RVVBfV1JBUFBFUl9ICisKKyNpbmNs
dWRlICJody9jb3JlL3N5c2J1cy5oIgorI2luY2x1ZGUgInFvbS9vYmplY3QuaCIKKworI2RlZmlu
ZSBUWVBFX1FVUF9XUkFQUEVSICJxdXAtd3JhcHBlciIKK09CSkVDVF9ERUNMQVJFX1NJTVBMRV9U
WVBFKFF1cFdyYXBwZXJTdGF0ZSwgUVVQX1dSQVBQRVIpCisKKyNkZWZpbmUgUVVQX1dSQVBQRVJf
TU1JT19TSVpFIDB4NjAwMAorCitzdHJ1Y3QgUXVwV3JhcHBlclN0YXRlIHsKKyAgICBTeXNCdXNE
ZXZpY2UgcGFyZW50X29iajsKKworICAgIE1lbW9yeVJlZ2lvbiBpb21lbTsKKworICAgIHVpbnQz
Ml90IGh3X3ZlcnNpb247Cit9OworCisjZW5kaWYgLyogSFdfTUlTQ19RVVBfV1JBUFBFUl9IICov
CmRpZmYgLS1naXQgYS9ody9taXNjL3F1cC13cmFwcGVyLmMgYi9ody9taXNjL3F1cC13cmFwcGVy
LmMKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAwMDAwMDAuLmM1M2U5YTllYzFhCi0t
LSAvZGV2L251bGwKKysrIGIvaHcvbWlzYy9xdXAtd3JhcHBlci5jCkBAIC0wLDAgKzEsODEgQEAK
Ky8qCisgKiBRVVAgd3JhcHBlciBkZXZpY2UKKyAqCisgKiBDb3B5cmlnaHQgKGMpIFF1YWxjb21t
IFRlY2hub2xvZ2llcywgSW5jLiBhbmQvb3IgaXRzIHN1YnNpZGlhcmllcy4KKyAqIFNQRFgtTGlj
ZW5zZS1JZGVudGlmaWVyOiBHUEwtMi4wLW9yLWxhdGVyCisgKi8KKworI2luY2x1ZGUgInFlbXUv
b3NkZXAuaCIKKyNpbmNsdWRlICJody9jb3JlL3FkZXYtcHJvcGVydGllcy5oIgorI2luY2x1ZGUg
Imh3L21pc2MvcXVwLXdyYXBwZXIuaCIKKyNpbmNsdWRlICJxZW11L2xvZy5oIgorCisjZGVmaW5l
IFJFR19RVVBWM19IV19WRVIgMHg0CisKK09CSkVDVF9ERUZJTkVfU0lNUExFX1RZUEUoUXVwV3Jh
cHBlclN0YXRlLCBxdXBfd3JhcHBlciwgUVVQX1dSQVBQRVIsCisgICAgICAgICAgICAgICAgICAg
ICAgICAgIFNZU19CVVNfREVWSUNFKQorCitzdGF0aWMgdWludDY0X3QgcXVwX3dyYXBwZXJfcmVh
ZCh2b2lkICpvcGFxdWUsIGh3YWRkciBvZmZzZXQsIHVuc2lnbmVkIHNpemUpCit7CisgICAgUXVw
V3JhcHBlclN0YXRlICpzID0gUVVQX1dSQVBQRVIob3BhcXVlKTsKKyAgICB1aW50NjRfdCB2YWx1
ZSA9IDA7CisKKyAgICBzd2l0Y2ggKG9mZnNldCkgeworICAgIGNhc2UgUkVHX1FVUFYzX0hXX1ZF
UjoKKyAgICAgICAgdmFsdWUgPSBzLT5od192ZXJzaW9uOworICAgICAgICBicmVhazsKKyAgICBk
ZWZhdWx0OgorICAgICAgICBxZW11X2xvZ19tYXNrKExPR19VTklNUCwgInF1cC13cmFwcGVyOiBy
ZWFkIGZyb20gdW5rbm93biBvZmZzZXQgMHglIgorICAgICAgICAgICAgICAgICAgICAgIEhXQURE
Ul9QUkl4ICJcbiIsIG9mZnNldCk7CisgICAgICAgIGJyZWFrOworICAgIH0KKworICAgIHJldHVy
biB2YWx1ZTsKK30KKworc3RhdGljIHZvaWQgcXVwX3dyYXBwZXJfd3JpdGUodm9pZCAqb3BhcXVl
LCBod2FkZHIgb2Zmc2V0LCB1aW50NjRfdCB2YWx1ZSwKKyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHVuc2lnbmVkIHNpemUpCit7CisgICAgcWVtdV9sb2dfbWFzayhMT0dfVU5JTVAsICJx
dXAtd3JhcHBlcjogd3JpdGUgdG8gb2Zmc2V0IDB4JSIKKyAgICAgICAgICAgICAgICAgIEhXQURE
Ul9QUkl4ICIgdmFsdWUgMHglIiBQUkl4NjQgIlxuIiwgb2Zmc2V0LCB2YWx1ZSk7Cit9CisKK3N0
YXRpYyBjb25zdCBNZW1vcnlSZWdpb25PcHMgcXVwX3dyYXBwZXJfb3BzID0geworICAgIC5yZWFk
ID0gcXVwX3dyYXBwZXJfcmVhZCwKKyAgICAud3JpdGUgPSBxdXBfd3JhcHBlcl93cml0ZSwKKyAg
ICAuZW5kaWFubmVzcyA9IERFVklDRV9MSVRUTEVfRU5ESUFOLAorICAgIC52YWxpZCA9IHsKKyAg
ICAgICAgLm1pbl9hY2Nlc3Nfc2l6ZSA9IDEsCisgICAgICAgIC5tYXhfYWNjZXNzX3NpemUgPSA0
LAorICAgIH0sCisgICAgLmltcGwgPSB7CisgICAgICAgIC5taW5fYWNjZXNzX3NpemUgPSA0LAor
ICAgICAgICAubWF4X2FjY2Vzc19zaXplID0gNCwKKyAgICB9LAorfTsKKworc3RhdGljIHZvaWQg
cXVwX3dyYXBwZXJfaW5pdChPYmplY3QgKm9iaikKK3sKKyAgICBRdXBXcmFwcGVyU3RhdGUgKnMg
PSBRVVBfV1JBUFBFUihvYmopOworCisgICAgbWVtb3J5X3JlZ2lvbl9pbml0X2lvKCZzLT5pb21l
bSwgb2JqLCAmcXVwX3dyYXBwZXJfb3BzLCBzLAorICAgICAgICAgICAgICAgICAgICAgICAgICBU
WVBFX1FVUF9XUkFQUEVSLCBRVVBfV1JBUFBFUl9NTUlPX1NJWkUpOworICAgIHN5c2J1c19pbml0
X21taW8oU1lTX0JVU19ERVZJQ0Uob2JqKSwgJnMtPmlvbWVtKTsKK30KKworc3RhdGljIGNvbnN0
IFByb3BlcnR5IHF1cF93cmFwcGVyX3Byb3BlcnRpZXNbXSA9IHsKKyAgICBERUZJTkVfUFJPUF9V
SU5UMzIoImh3LXZlcnNpb24iLCBRdXBXcmFwcGVyU3RhdGUsIGh3X3ZlcnNpb24sCisgICAgICAg
ICAgICAgICAgICAgICAgIDB4MzAxMDAwMDApLAorfTsKKworc3RhdGljIHZvaWQgcXVwX3dyYXBw
ZXJfZmluYWxpemUoT2JqZWN0ICpvYmopCit7Cit9CisKK3N0YXRpYyB2b2lkIHF1cF93cmFwcGVy
X2NsYXNzX2luaXQoT2JqZWN0Q2xhc3MgKmtsYXNzLCBjb25zdCB2b2lkICpkYXRhKQoreworICAg
IERldmljZUNsYXNzICpkYyA9IERFVklDRV9DTEFTUyhrbGFzcyk7CisKKyAgICBkZXZpY2VfY2xh
c3Nfc2V0X3Byb3BzKGRjLCBxdXBfd3JhcHBlcl9wcm9wZXJ0aWVzKTsKKyAgICBkYy0+ZGVzYyA9
ICJRdWFsY29tbSBRVVAgd3JhcHBlciI7Cit9CmRpZmYgLS1naXQgYS9ody9taXNjL0tjb25maWcg
Yi9ody9taXNjL0tjb25maWcKaW5kZXggNjg1YjdmZjFlN2EuLjVmNTk2YjkxODA4IDEwMDY0NAot
LS0gYS9ody9taXNjL0tjb25maWcKKysrIGIvaHcvbWlzYy9LY29uZmlnCkBAIC0yOTksNiArMjk5
LDkgQEAgY29uZmlnIEsyMzBfREVDT01QX0daSVAKIGNvbmZpZyBTT1BIR09fQ1YxODAwQl9DTEsK
ICAgICBib29sCiAKK2NvbmZpZyBRVVBfV1JBUFBFUgorICAgIGJvb2wKKwogc291cmNlIG1hY2lv
L0tjb25maWcKIAogY29uZmlnIFFDT01fUURTUDZTU19DTEsKZGlmZiAtLWdpdCBhL2h3L21pc2Mv
bWVzb24uYnVpbGQgYi9ody9taXNjL21lc29uLmJ1aWxkCmluZGV4IDdhMDcxYWY4MmIwLi45NDBk
ZWU3MDRiZCAxMDA2NDQKLS0tIGEvaHcvbWlzYy9tZXNvbi5idWlsZAorKysgYi9ody9taXNjL21l
c29uLmJ1aWxkCkBAIC0xODIsMyArMTgyLDYgQEAgc3lzdGVtX3NzLmFkZCh3aGVuOiAnQ09ORklH
X0FYSUFET19DTEsnLCBpZl90cnVlOiBmaWxlcygnYXhpYWRvX2Nsay5jJykpCiAKICMgUXVhbGNv
bW0gSGV4YWdvbiBEU1Agc3Vic3lzdGVtcwogc3lzdGVtX3NzLmFkZCh3aGVuOiAnQ09ORklHX1FD
T01fUURTUDZTU19DTEsnLCBpZl90cnVlOiBmaWxlcygncWNvbS1xZHNwNnNzLWNsay5jJykpCisK
KyMgUXVhbGNvbW0gUVVQIGRldmljZXMKK3N5c3RlbV9zcy5hZGQod2hlbjogJ0NPTkZJR19RVVBf
V1JBUFBFUicsIGlmX3RydWU6IGZpbGVzKCdxdXAtd3JhcHBlci5jJykpCi0tIAoyLjM0LjEKCg==

