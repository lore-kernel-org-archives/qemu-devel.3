Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B30606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M7QhLy0j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aYRtcEBs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0sk-0002wb-Hb; Wed, 16 Dec 2026 21:06:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sh-0002sd-ET
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:07 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sb-0001As-OE
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:05 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNu2xk1744459
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qtQng9Gj59aWY7kd/ooPWdPMceMNdD+YmjCreXi/A/Y=; b=M7QhLy0jJtN25uYk
 CRuKg0mPvSVvUEvlqlDTJekN1DQ2skEESREGQxCmjrkrhNadBfR/VNf+PjQTf2Yr
 P+WE+aADEv6q/FTH7Xx2D8fgwG00Nx7O/TthsxcJLok2gwiNS1UFExXoEnlLQbP1
 i9I9SN94oDyiFJ6PD+BOVfVnj9KS5sBUJt2B0Ums7Zc7lXGy729lMU4LI4yUfFfM
 8qo7UeCfKxo/31FM6TmEXPop5cTQ5l133xUaXN/LNgKuwm9FIKZ2nac0FAXVD6ii
 JnsoB+AI4gO6INL/gb709YH3ldrH/u3tTOa6BFFwHYkYKwX3+L9Ofwg0juHJntBj
 NXixlw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e1k63-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:49 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso226980eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473148; x=1798077948; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=qtQng9Gj59aWY7kd/ooPWdPMceMNdD+YmjCreXi/A/Y=;
 b=aYRtcEBsvv6PU9rjhOUEGX1NQ8ftNWSCtUzd2E/Y2j6GT2VCyZ3xOpQubaufZ7HzvU
 RwdLuuLBxPB6tGgyfqHuSyU8t//RYNh6bdrkhyYf0+tSILWAX79s1uAPHyTcsfRE8290
 d/Yy6yArjxXwrdo3TrHzsQukF0tOCt36aY60LxywRKnOahj0nU5Qzz/87sM6ekcugqHV
 WpArfg8KVjkMnsIlurBwh4LJYxR5KMsZirpS6hTmws6WgYzzvwxkSKM3fCwgsqOy4SNV
 unESxU5uVaJenTxWt0YhXrOf2MU0udy0xShUkc+PxOve+TTnOUe7jLu5EA+G9J/UvEG9
 QTZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473148; x=1798077948;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qtQng9Gj59aWY7kd/ooPWdPMceMNdD+YmjCreXi/A/Y=;
 b=xy7v5HkzIqZnfjSgsfFctmMcDsd25QMb+bcr4V9UOqR4D1HR6TeURNX3hfP+4g9bOg
 GcKTmZNggAtb3XxKjCbzUKjkjzDDnk1hCZ1DFoB+pKgxyEyxQvEjUyTRFPY69Zraz5EC
 CTB0Q8PesZm8pjyYQ3m3O4YEMhkq/S4Q+EwFap+is4qkIVc65Ak6IWaRcu2TRL2Oel1Q
 tbcDwWqBQNEM3qC3OMpWuZkzTbRisYFtwBi6NUS+mE+Rf7nLmgNllIk9npfLDh+Gezew
 HMijxGLSTyq+TMdEMAqzVQY/0MSedWJ4T8wtoyz8t2XxYI9sYrF6v4/pK6qIxfvbjwNF
 2Y/Q==
X-Gm-Message-State: AB4q+uHcgThhvRvA4MvuWG3Zz5lYbElUBpL7EpUEAXczLTLztNP18sjx
 KMkDI1pzH2aaue28QNAjKZILPPbyRHa6yIUQ+rOkc67o/Qq4/B14DCay596rS6YduWpSZYiNP72
 oZPO4zaxIj5ciLD1umEbQdnecnsyVc3M65lJzD2ceFMOuVqjeXnA94acZPm2L27AiFw==
X-Gm-Gg: AZFdTZdk/DVDTMYKM8Ow3K4piaFphUYBMlpwCWLyZ5+8wpQvlGSeZ5Sd0j1+SccGj9m
 8oC6JX9wB5QhLD0ehIHH5Cwy7Fo4GiC55iMGE7VCJA4vUHypcg8O+k2tzWl9tTinFfXWQc7ecV5
 dJKjO/dO//aZLnHQU028HnrLjV2s4bVgnNrbklyRZkii4PEWVw0O76ECFQdi30PivgPfGn6R1T+
 vYkCCeiXL2NxA1IRSbu1wF/zgpD3B9DpTUZulDe9l1VGECpTnNXxsQESUxWhfAJ/0sKpkfHanJF
 lrgPeGyrckWsyBkfKY7w0mC2b3e08hUHa5IaGMB8q7nJm/wnxAQw4ur0aXDIsH/bvrhnrzSpHkx
 HgG7J3eWR3/LnoKZyp4HCy8gzxBG4cyUbXIMskVgRMQESLMY0UcH9Dn7Ia4+4ERoUIDvUXdyaGF
 lNYlfra8LNeoQdFqg+Vx8Z4kfwpu61Vkmy
X-Received: by 2002:a05:7301:5f04:b0:387:43db:4d6 with SMTP id
 5a478bee46e88-38a725b21d8mr296477eec.5.1797473148131; 
 Wed, 16 Dec 2026 18:05:48 -0800 (PST)
X-Received: by 2002:a05:7301:5f04:b0:387:43db:4d6 with SMTP id
 5a478bee46e88-38a725b21d8mr296445eec.5.1797473147540; 
 Wed, 16 Dec 2026 18:05:47 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:47 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 22/35] tests/functional/hexagon: update arch tests to v0.3.7
Date: Wed, 16 Dec 2026 18:04:50 -0800
Message-Id: <20261217020503.579134-23-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23437d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=5vFef2XoAAAA:20 a=EUspDBNiAAAA:8 a=uwANM8pl1I5116AnhqAA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: IohcvUXXR261qQzJzM3gtqxjy5vmt9Im
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX+r8Zt2CIuZOO
 UI2p0tSrVJtHxzuLUS4Sv4rKvEhN6kLsHBK5YsnOjexoeR/HU8ZlXUPH+e2128+AnwNhwMfXbJ/
 0xXJA328Wvb4fePUrhoOxz3tGWpOiYI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX9TfEbX7RPgoC
 027nQNl0RosThMyWdHho8cN9KHO5MXjn6HUNYQqVrgxSX4ILebflmQ6QBL6OJLv3ilSB0sE3+oD
 /ya1u1lMyBCORfe3kyd8Glw8kaJZUxaejTInFLNdVHVauGA7CPDBpgluGU2l7FA3XfzopXQVLbx
 ampRyMkwyJ7wbMwWInhKg68WuFlkvjTfKIM+ruYYCRs8hPDrv9NusbMkX8IaSuNLqhCtN7RA5LY
 30ZBCO9vF78G9Szd2wTVpu1fA2WlYhwyVTyH6GL8YROrL9593s6sEH/QTpvj1E0auWWaEMY0u+e
 mxUnROztmoOARvDtiKdKn38WTPPbk2cs8G5rwAg2ZtCSlF67Y9+aJpfvbmWBxcB0BdBgLbB28D7
 FaAaCtVlA15dr7hlA7p6J0HEJs0ku9P/uuIZnVtxSfK9SOJEkWh4GRe3Yebtcg5+QOG5MAZOjUI
 zrVMIIeliBsVHE6Gctw==
X-Proofpoint-ORIG-GUID: IohcvUXXR261qQzJzM3gtqxjy5vmt9Im
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170008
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VXBkYXRlIHRvIG5ld2VyIGFyY2ggdGVzdHMgd2hpY2ggZXhlcmNpc2UgdGhlIFBNVSBmdW5jdGlv
bmFsaXR5LgoKUmV2aWV3ZWQtYnk6IFBpZXJyaWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJvdXZpZXJA
b3NzLnF1YWxjb21tLmNvbT4KU2lnbmVkLW9mZi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBv
c3MucXVhbGNvbW0uY29tPgotLS0KIHRlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X2FyY2hf
dGVzdHMucHkgfCA0NCArKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAzNCBp
bnNlcnRpb25zKCspLCAxMCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS90ZXN0cy9mdW5jdGlv
bmFsL2hleGFnb24vdGVzdF9hcmNoX3Rlc3RzLnB5IGIvdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29u
L3Rlc3RfYXJjaF90ZXN0cy5weQppbmRleCBhNDM3ZTRkNGFhYy4uZTFmOGVhMjEyNWUgMTAwNzU1
Ci0tLSBhL3Rlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X2FyY2hfdGVzdHMucHkKKysrIGIv
dGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL3Rlc3RfYXJjaF90ZXN0cy5weQpAQCAtNCw2ICs0LDgg
QEAKICMKICMgU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEdQTC0yLjAtb3ItbGF0ZXIKIAoraW1w
b3J0IHRocmVhZGluZworCiBmcm9tIHFlbXVfdGVzdCBpbXBvcnQgUWVtdVN5c3RlbVRlc3QsIEFz
c2V0CiBmcm9tIHFlbXVfdGVzdC5jbWQgaW1wb3J0IHdhaXRfZm9yX2NvbnNvbGVfcGF0dGVybgog
CkBAIC0yMSwxNyArMjMsMzUgQEAgY2xhc3MgQXJjaFRlc3RzVWFydChRZW11U3lzdGVtVGVzdCk6
CiAKICAgICBBU1NFVF9UQVJCQUxMID0gQXNzZXQoCiAgICAgICAgICJodHRwczovL2dpdGh1Yi5j
b20vcXVhbGNvbW0vcWVtdS1oZXhhZ29uLXRlc3RpbmcvcmVsZWFzZXMvIgotICAgICAgICAiZG93
bmxvYWQvdjAuMy4xL2FyY2hfdGVzdHNfdWFydC50YXIuZ3oiLAotICAgICAgICAiMWJhYmE1OWFk
MjljMjRhM2QzODA0M2NjOWY2ODQ2ZmQiCi0gICAgICAgICJmZDNmODhlOGI2NzUwMWMxMzcyMjkx
NmM2Yzc0NGMzYyIsCisgICAgICAgICJkb3dubG9hZC92MC4zLjcvYXJjaF90ZXN0c191YXJ0LnRh
ci5neiIsCisgICAgICAgICJhNGNiOTYxZGFkZDQ5OTk4NDI5ZjM3YTFhN2I2YzhjMiIKKyAgICAg
ICAgIjljZmU4OGRjNWRjMDgyNjhhODJiMDVkOTlkMDI2ZWJhIiwKICAgICApCiAgICAgQVNTRVRf
U0VNSUhPU1RJTkdfVEFSQkFMTCA9IEFzc2V0KAogICAgICAgICAiaHR0cHM6Ly9naXRodWIuY29t
L3F1YWxjb21tL3FlbXUtaGV4YWdvbi10ZXN0aW5nL3JlbGVhc2VzLyIKLSAgICAgICAgImRvd25s
b2FkL3YwLjMuMS9hcmNoX3Rlc3RzX3NlbWlob3N0aW5nLnRhci5neiIsCi0gICAgICAgICIzN2I0
NjAxNDZlN2EyYTY4OThiYTY0NTRkZmVhN2UxYyIKLSAgICAgICAgIjY0MDUzYjMxZThlM2FjZjdj
OTdlN2U4MjIwOWI2YmRhIiwKKyAgICAgICAgImRvd25sb2FkL3YwLjMuNy9hcmNoX3Rlc3RzX3Nl
bWlob3N0aW5nLnRhci5neiIsCisgICAgICAgICI0ZmQxOWIzYjk0NDk3OGNlMDU2MzhkOWViMjBi
Njg5OSIKKyAgICAgICAgIjQ5ZjU3NzI1YTViZjRhM2E1MTE2ZGJmZWIwZDRkOGQ5IiwKICAgICAp
CiAKKyAgICBkZWYgbGF1bmNoX2FuZF93YWl0X2Zvcl9wYXNzKHNlbGYpIC0+IE5vbmU6CisgICAg
ICAgICIiIgorICAgICAgICBSdW4gdGhlIGd1ZXN0IHVudGlsIGl0IHByaW50cyBQQVNTIG9uIHRo
ZSBjb25zb2xlLgorCisgICAgICAgIFN0YXJ0IHRoZSBndWVzdCBwYXVzZWQgYW5kIHJlYWQgdGhl
IGNvbnNvbGUgd2hpbGUgcmVzdW1pbmcgaXQuICBUaGlzCisgICAgICAgIHByZXZlbnRzIGEgZnVs
bCBjb25zb2xlIHNvY2tldCBmcm9tIGJsb2NraW5nIHRoZSBndWVzdCB3aGlsZSBpdCBob2xkcwor
ICAgICAgICB0aGUgQlFMIGFuZCBwcmV2ZW50cyBRTVAgZnJvbSByZXBseWluZy4KKyAgICAgICAg
IiIiCisgICAgICAgIHNlbGYudm0uYWRkX2FyZ3MoIi1TIikKKyAgICAgICAgc2VsZi52bS5sYXVu
Y2goKQorICAgICAgICByZXN1bWUgPSB0aHJlYWRpbmcuVGhyZWFkKHRhcmdldD1zZWxmLnZtLmNt
ZCwgYXJncz0oImNvbnQiLCksCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZGFl
bW9uPVRydWUpCisgICAgICAgIHJlc3VtZS5zdGFydCgpCisgICAgICAgIHRyeToKKyAgICAgICAg
ICAgIHdhaXRfZm9yX2NvbnNvbGVfcGF0dGVybihzZWxmLCAiUEFTUyIpCisgICAgICAgIGZpbmFs
bHk6CisgICAgICAgICAgICByZXN1bWUuam9pbih0aW1lb3V0PTMwKQorCiAgICAgZGVmIHJ1bl91
YXJ0X3Rlc3Qoc2VsZiwgdGVzdF9uYW1lOiBzdHIsCiAgICAgICAgICAgICAgICAgICAgICAgbWFj
aGluZTogc3RyID0gInZpcnQiKSAtPiBOb25lOgogICAgICAgICAiIiIKQEAgLTQ0LDggKzY0LDcg
QEAgZGVmIHJ1bl91YXJ0X3Rlc3Qoc2VsZiwgdGVzdF9uYW1lOiBzdHIsCiAgICAgICAgIHNlbGYu
dm0uc2V0X2NvbnNvbGUoKQogICAgICAgICBzZWxmLnNldF92bV9hcmcoIi1kaXNwbGF5IiwgIm5v
bmUiKQogICAgICAgICBzZWxmLnNldF92bV9hcmcoIi1rZXJuZWwiLCB0YXJnZXRfYmluKQotICAg
ICAgICBzZWxmLnZtLmxhdW5jaCgpCi0gICAgICAgIHdhaXRfZm9yX2NvbnNvbGVfcGF0dGVybihz
ZWxmLCAiUEFTUyIpCisgICAgICAgIHNlbGYubGF1bmNoX2FuZF93YWl0X2Zvcl9wYXNzKCkKIAog
ICAgIGRlZiBydW5fc2VtaWhvc3RpbmdfdGVzdChzZWxmLCB0ZXN0X25hbWU6IHN0ciwKICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgbWFjaGluZTogc3RyID0gIlY4MVFBXzEiKSAtPiBOb25l
OgpAQCAtNTYsOCArNzUsNyBAQCBkZWYgcnVuX3NlbWlob3N0aW5nX3Rlc3Qoc2VsZiwgdGVzdF9u
YW1lOiBzdHIsCiAgICAgICAgIHNlbGYudm0uc2V0X2NvbnNvbGUoc2VtaWhvc3Rpbmc9VHJ1ZSkK
ICAgICAgICAgc2VsZi5zZXRfdm1fYXJnKCItZGlzcGxheSIsICJub25lIikKICAgICAgICAgc2Vs
Zi5zZXRfdm1fYXJnKCIta2VybmVsIiwgdGFyZ2V0X2JpbikKLSAgICAgICAgc2VsZi52bS5sYXVu
Y2goKQotICAgICAgICB3YWl0X2Zvcl9jb25zb2xlX3BhdHRlcm4oc2VsZiwgIlBBU1MiKQorICAg
ICAgICBzZWxmLmxhdW5jaF9hbmRfd2FpdF9mb3JfcGFzcygpCiAKICAgICBkZWYgdGVzdF9leGNl
cHRpb25zKHNlbGYpIC0+IE5vbmU6CiAgICAgICAgICIiIlRlc3RzIGV4Y2VwdGlvbiBkZWxpdmVy
eSBmb3IgdHJhcCBpbnN0cnVjdGlvbnMsIHByaXZpbGVnZQpAQCAtMTI4LDYgKzE0NiwxMiBAQCBk
ZWYgdGVzdF9odnhfY29udGV4dChzZWxmKSAtPiBOb25lOgogICAgICAgICAiIiIKICAgICAgICAg
c2VsZi5ydW5fdWFydF90ZXN0KCJ0ZXN0X2h2eF9jb250ZXh0IikKIAorICAgIGRlZiB0ZXN0X3Bt
dShzZWxmKSAtPiBOb25lOgorICAgICAgICAiIiJUZXN0cyB2ODUgUE1VIHJlZ2lzdGVyIGFjY2Vz
cyBhbmQgZXZlbnRzIGZvciBwYWNrZXRzLCBtZW1vcnksCisgICAgICAgIEhWWCwgZ3Vlc3QgbW9k
ZSwgYW5kIHVzZXIgbW9kZS4KKyAgICAgICAgIiIiCisgICAgICAgIHNlbGYucnVuX3NlbWlob3N0
aW5nX3Rlc3QoInRlc3RfcG11IiwgbWFjaGluZT0iVjg1UUFfMSIpCisKIAogaWYgX19uYW1lX18g
PT0gIl9fbWFpbl9fIjoKICAgICBRZW11U3lzdGVtVGVzdC5tYWluKCkKLS0gCjIuMzQuMQoK

