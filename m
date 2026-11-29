Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD921606A323
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WrDByq+Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCjWbXNK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXiV4-00077G-Id; Sun, 29 Nov 2026 12:15:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xXiUl-00073a-5z
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:15:26 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xXiUj-0004JB-1k
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:15:22 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ATALDli1674515
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 17:15:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Dycv0ffpOVX428w+MQqS97N3G7y1RWLQeTKAoLT43zs=; b=WrDByq+QoHBvPIF8
 2dZnoSn4NH694KcUN5jsamKQKUZLM8Qz/DIIwBwpIEJbGHs7ruwmFVWBVL2/1mLg
 H1RcWwcshp45OlF1YDVJaM6ZDZVM8qnc3c8cynQKqyleevdNpa0B2MdgVzTHIOqm
 atnX9Jruy9KFsENgPI9g+vEaBivoLNs7GOkBcOV5N1seZz4HCO5LiF11NSNyYhsP
 R9+aq3EpVifHVo/AN3hU5Q27+JrieD2hws1dbYCmVqlXms+cnWQltWT2A1psXPHX
 uZ3CiI2TEOprbulRZZF0i3T4saqzdK3liuO1W4v4nx4nVdQ03u46m/nPlv8ft4mv
 TULNvg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7manus2n-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 17:15:16 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-3869865a304so8672925eec.0
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 09:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795972516; x=1796577316; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Dycv0ffpOVX428w+MQqS97N3G7y1RWLQeTKAoLT43zs=;
 b=NCjWbXNKc6j4PaWIu9WJmc/R4YjAdhzn6zgTk3hRFK2SdG5fZbMivyepxbq5HpqSvP
 TKG0lzevZZ0gQq8W8Hha7skqPHigCPD56bMwCEJPo20GlkSbduNZnlP3HHPgsDCsM6d+
 QwabzZ0mxYYSCRNmUJ/EXAhQNEWMAPM3JTdnKfOfhqFbLC7mwEQbeRcJpRk3lwOmbb4W
 VdlpvP3y8TuhwQOPz3YtoeaEGZAAkXRV4d6sBWcXoVBxE+ls3qQaP7YH6kGsIjd2UZPp
 npiQZUvQod59dkswwERKKYYPEYGv6D5OFFZjHsJ0RLzrQcfj8P5SA3lx8h6O2tsyJiZN
 GO8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972516; x=1796577316;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Dycv0ffpOVX428w+MQqS97N3G7y1RWLQeTKAoLT43zs=;
 b=nlDrgcVQdvE7nzne8KYX2uv3mgC1LhbbSshiR55yam24Dqwd7I01BmvdkxhR/gzWBj
 I8LhpYHh8t5OtumrsN9g3GEU46t55iH8jda5rVO5SysfVUrtiLeRBYRf8Yk2v+Qr/pyA
 w+LuExgJKXyhKGSQNywJ+OhUYM8642oSxyQ4RN1oBVVLTbFDB08MArCzqnh+MGa0Qbgr
 OCI4zSKSffZJ5Gwr7btvCktWfe0SOR5kLY5DiVjD7/bkkVviWSYZVbdMhiBxDc/a/WyL
 wF87JZdH2HH6z7eV+sGdi3fRa+cVwi4WmsUk/tZROWhumoZDcWOxDawpH6HX6PP8tQQt
 bskQ==
X-Gm-Message-State: APuU4Z9e7s6MkGY4MRtJs/dMS2hLst6ZE/8skfovEtDw881iOQ1IGIcy
 fxFouwopVfO5XwbFhusZZAPJDGjIMUMX8yzCJjk9ngMt/Ex43pQgPFaAaOzm3DAqVKTG43mkvgN
 apV+d7/bot4PoRjGL9vpx+POUooADlKMwwmSDfQ6w2yVi8qWeuQ4guha1XhoLZHnWdg==
X-Gm-Gg: AZFdTZezGyPQHWskmr+JgskKTLJqnU4aSjNbC2j3tRgUIW4SpMnTE3yJ6OMjsPp/qpz
 d3eOc3TlK6ZQHvHPTqq8UqIJ1hRzKXb7ymWPOsfE31zsRo97OJ42bpyr4kwW2uVFFTBIoo46RPa
 BkqzIDmlseaYfCHKGlUk/c8Vwfu1Gv82KGVBcDoTKD3EHU46dIwsk4YDL+aaxVN/Edh8WbSpZ6Q
 7Y4GGPnFv4lgNqC+kwD7Gz6dPVi0ZfaKJi6jhNuReTmeVCLINlFWu4uCyTtoh3/0ZmvrI2+AFBQ
 OsSOEeGz7bMO1bf4kU3ekUVBJr8fa9HkWxSOz23OLhdMuMFX2n6sOge3FYWvbV97DGmgaGRvfwW
 DUM7n+NFbjGMmXr18V3wA5fvDKzmv3tFX/gDEOyg8o3sqXjkPvWCyieTPNukULUez7uO26cPl/G
 pHwUy8LhxdnLtJmq82iSCuSg==
X-Received: by 2002:a05:7301:4710:b0:378:314:4042 with SMTP id
 5a478bee46e88-385702587c5mr27187623eec.14.1795972515405; 
 Sun, 29 Nov 2026 09:15:15 -0800 (PST)
X-Received: by 2002:a05:7301:4710:b0:378:314:4042 with SMTP id
 5a478bee46e88-385702587c5mr27187597eec.14.1795972514839; 
 Sun, 29 Nov 2026 09:15:14 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385672c6f31sm90456956eec.15.2026.11.29.09.15.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:15:13 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Ani Sinha <anisinha@redhat.com>, Brian Cain <brian.cain@oss.qualcomm.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>
Subject: [PATCH for-12.0 v3 2/5] dump: let targets set e_flags in the ELF core
 header
Date: Sun, 29 Nov 2026 09:15:06 -0800
Message-Id: <20261129171509.686114-3-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129171509.686114-1-brian.cain@oss.qualcomm.com>
References: <20261129171509.686114-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: 9N27nR25yJdX5LPNS6fOZnzNrmBZuZOo
X-Proofpoint-GUID: 9N27nR25yJdX5LPNS6fOZnzNrmBZuZOo
X-Authority-Analysis: v=2.4 cv=Qc/zLcbv c=1 sm=1 tr=0 ts=6b0c5da4 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=d927mnl5WceuBYyLXBcA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA2OCBTYWx0ZWRfX0gpFTqi6n6vQ
 a9Fm/CLO5PzQl6mqxeA3qkTn3jY07ldWwokrlbR8vLhZdoPGjJATIr88nCCzJGRcIlz8E2WucPs
 OjmQW3U4FozPbeD2R5Yk4JpiBFgAcmFVpWpYfdUBRRc+aSRGWd/cH7ugwk1Dxf2NGa2r1KJPnVl
 DCSB2VlJJbA6mUBYFKmYTEDMtsAmLxrlMcg8gfysYx5C6XbD2Jd5ZGSitEgNGKzT7wsMooe6ngd
 3PleEFP844rYNpjvbhmyq4a2LSFJyeyrtXjrMV5c5f9q5Tl0Qw1NCeB6hndDz7CdJEc16j4hgAg
 99HhBuJuV3bR2CaubyTcPXj3Uot0iAtM1U6DxDN71R/TZG3LTcgL6Q5fQtZ/GuRQTIQmXj0CSg5
 JENXfJc/uKfwgSzyFxLrQC+8S+9KtDksqug93ujizGqthMxZK1csmfl+6pGwqHtIgKzy/mZaC7y
 OXrnU2wGjK/rwGb/Alw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA2OCBTYWx0ZWRfX1g/Yyq+gXJox
 PEltzCqtBOLYoFVskqD8YXSRZM2pBe18W6XrtZWXDfO0FOQdXb+91NRJ0R/FH1CBBr9WZSp5VtS
 2lgblgQpWzjn/CUT4dKfvUA3xISOERE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290068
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U29tZSB0YXJnZXRzIGVuY29kZSBtYWNoaW5lIGRldGFpbHMgaW4gdGhlIEVMRiBoZWFkZXIgZV9m
bGFncyBmaWVsZCwKaGV4YWdvbiBmb3IgZXhhbXBsZSBpbmNsdWRzIHRoZSBJU0EgdmVyc2lvbi4K
CkFkZCBhIGRfZmxhZ3MgbWVtYmVyIHRvIEFyY2hEdW1wSW5mbyBhbmQgZW1pdCBpdCBpbiB0aGUg
RUxGezMyLDY0fSBoZWFkZXJzLgoKUmV2aWV3ZWQtYnk6IEhlbGdlIERlbGxlciA8ZGVsbGVyQGdt
eC5kZT4KUmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJvdXZpZXJAb3Nz
LnF1YWxjb21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3Mu
cXVhbGNvbW0uY29tPgotLS0KIGluY2x1ZGUvc3lzdGVtL2R1bXAtYXJjaC5oIHwgMSArCiBkdW1w
L2R1bXAuYyAgICAgICAgICAgICAgICB8IDIgKysKIDIgZmlsZXMgY2hhbmdlZCwgMyBpbnNlcnRp
b25zKCspCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9zeXN0ZW0vZHVtcC1hcmNoLmggYi9pbmNsdWRl
L3N5c3RlbS9kdW1wLWFyY2guaAppbmRleCA4NmI5YWUxNWI2YS4uZjQyZTBlNDhjZjUgMTAwNjQ0
Ci0tLSBhL2luY2x1ZGUvc3lzdGVtL2R1bXAtYXJjaC5oCisrKyBiL2luY2x1ZGUvc3lzdGVtL2R1
bXAtYXJjaC5oCkBAIC0xOCw2ICsxOCw3IEBAIHN0cnVjdCBBcmNoRHVtcEluZm8gewogICAgIGlu
dCBkX21hY2hpbmU7ICAgICAgICAgICAvKiBBcmNoaXRlY3R1cmUgKi8KICAgICBpbnQgZF9lbmRp
YW47ICAgICAgICAgICAgLyogRUxGREFUQTJMU0Igb3IgRUxGREFUQTJNU0IgKi8KICAgICBpbnQg
ZF9jbGFzczsgICAgICAgICAgICAgLyogRUxGQ0xBU1MzMiBvciBFTEZDTEFTUzY0ICovCisgICAg
dWludDMyX3QgZF9mbGFnczsgICAgICAgIC8qIE1hY2hpbmUtc3BlY2lmaWMgZV9mbGFncyBvZiB0
aGUgRUxGIGhlYWRlciAqLwogICAgIHVpbnQzMl90IHBhZ2Vfc2l6ZTsgICAgICAvKiBUaGUgdGFy
Z2V0J3MgcGFnZSBzaXplLiBJZiBpdCdzIHZhcmlhYmxlIGFuZAogICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgKiB1bmtub3duLCB0aGVuIHRoaXMgc2hvdWxkIGJlIHRoZSBtYXhpbXVtLiAq
LwogICAgIHVpbnQ2NF90IHBoeXNfYmFzZTsgICAgICAvKiBUaGUgdGFyZ2V0J3MgcGh5c21lbSBi
YXNlLiAqLwpkaWZmIC0tZ2l0IGEvZHVtcC9kdW1wLmMgYi9kdW1wL2R1bXAuYwppbmRleCA2YjU2
ODUxNjk2MC4uZGIyOTgzYzI0NjMgMTAwNjQ0Ci0tLSBhL2R1bXAvZHVtcC5jCisrKyBiL2R1bXAv
ZHVtcC5jCkBAIC0xNTcsNiArMTU3LDcgQEAgc3RhdGljIHZvaWQgcHJlcGFyZV9lbGY2NF9oZWFk
ZXIoRHVtcFN0YXRlICpzLCBFbGY2NF9FaGRyICplbGZfaGVhZGVyKQogICAgIGVsZl9oZWFkZXIt
PmVfdHlwZSA9IGNwdV90b19kdW1wMTYocywgRVRfQ09SRSk7CiAgICAgZWxmX2hlYWRlci0+ZV9t
YWNoaW5lID0gY3B1X3RvX2R1bXAxNihzLCBzLT5kdW1wX2luZm8uZF9tYWNoaW5lKTsKICAgICBl
bGZfaGVhZGVyLT5lX3ZlcnNpb24gPSBjcHVfdG9fZHVtcDMyKHMsIEVWX0NVUlJFTlQpOworICAg
IGVsZl9oZWFkZXItPmVfZmxhZ3MgPSBjcHVfdG9fZHVtcDMyKHMsIHMtPmR1bXBfaW5mby5kX2Zs
YWdzKTsKICAgICBlbGZfaGVhZGVyLT5lX2Voc2l6ZSA9IGNwdV90b19kdW1wMTYocywgc2l6ZW9m
KCplbGZfaGVhZGVyKSk7CiAgICAgZWxmX2hlYWRlci0+ZV9waG9mZiA9IGNwdV90b19kdW1wNjQo
cywgcy0+cGhkcl9vZmZzZXQpOwogICAgIGVsZl9oZWFkZXItPmVfcGhlbnRzaXplID0gY3B1X3Rv
X2R1bXAxNihzLCBzaXplb2YoRWxmNjRfUGhkcikpOwpAQCAtMTg0LDYgKzE4NSw3IEBAIHN0YXRp
YyB2b2lkIHByZXBhcmVfZWxmMzJfaGVhZGVyKER1bXBTdGF0ZSAqcywgRWxmMzJfRWhkciAqZWxm
X2hlYWRlcikKICAgICBlbGZfaGVhZGVyLT5lX3R5cGUgPSBjcHVfdG9fZHVtcDE2KHMsIEVUX0NP
UkUpOwogICAgIGVsZl9oZWFkZXItPmVfbWFjaGluZSA9IGNwdV90b19kdW1wMTYocywgcy0+ZHVt
cF9pbmZvLmRfbWFjaGluZSk7CiAgICAgZWxmX2hlYWRlci0+ZV92ZXJzaW9uID0gY3B1X3RvX2R1
bXAzMihzLCBFVl9DVVJSRU5UKTsKKyAgICBlbGZfaGVhZGVyLT5lX2ZsYWdzID0gY3B1X3RvX2R1
bXAzMihzLCBzLT5kdW1wX2luZm8uZF9mbGFncyk7CiAgICAgZWxmX2hlYWRlci0+ZV9laHNpemUg
PSBjcHVfdG9fZHVtcDE2KHMsIHNpemVvZigqZWxmX2hlYWRlcikpOwogICAgIGVsZl9oZWFkZXIt
PmVfcGhvZmYgPSBjcHVfdG9fZHVtcDMyKHMsIHMtPnBoZHJfb2Zmc2V0KTsKICAgICBlbGZfaGVh
ZGVyLT5lX3BoZW50c2l6ZSA9IGNwdV90b19kdW1wMTYocywgc2l6ZW9mKEVsZjMyX1BoZHIpKTsK
LS0gCjIuMzQuMQoK

