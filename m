Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4736606A322
	for <qemu-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iAd9z6fC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PweC9s4D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xYudc-0005y8-Bd; Wed, 02 Dec 2026 19:25:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYudZ-0005vt-J1
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:25:25 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYudX-0005lW-KA
 for qemu-devel@nongnu.org; Wed, 02 Dec 2026 19:25:25 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B306NJl1791863
 for <qemu-devel@nongnu.org>; Thu, 3 Dec 2026 00:25:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 FohfavjU+NHkS3+P/QbWcfYFfPuuMUzymePv/PNPnkw=; b=iAd9z6fCucFB8uBz
 PlXDLT4ZN1Do9kXlMx9Nm6GW2ffAbJW+mDdVcAu6iCoKHnJAcpM7lv2FaMRXECSV
 HHjG1tcPXJjBUMlWcyMzDdJ6/VdB2kS/qUk12tgMP0KA18mK1CHAqMo+BgtbrsKA
 rw0Ro1XnGDJYfiLYThkT+pyzAeLQBlIDDPVXuFMW486Uy4QEBhvhyWljY/I7fgFU
 9nxdbTsm28mEn2mPNIsskwsv1AVhxFA7j6EuufqTBlMsXZ/8eLuFuKhoFR7FX+pL
 ksjI+5O2iptcGaGrzlm648wR6Pxw9ps11maWL0erlvlSKgcOBQmiq5ULMdSlycvK
 77TRXA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypab13-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 03 Dec 2026 00:25:22 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso13660816eec.0
 for <qemu-devel@nongnu.org>; Wed, 02 Dec 2026 16:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796257522; x=1796862322; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FohfavjU+NHkS3+P/QbWcfYFfPuuMUzymePv/PNPnkw=;
 b=PweC9s4DJHByEM422eKzk9KNnqnCVOH6DzJ2ibVbGZF+KFtdLI13F6quKY6aFNIbB0
 EyZvdukXh3KyDW/K5O7rgx8MtiMHAyHTSqQnwUkF7hS5tD4Rzzx7xJwjtNei7oiq2crS
 o2pWnqtVa1pOppzsFWmDY+gRHNTSoTUGmyfZrcg26mSyc2XBlsVbqy/zBBn/5i9Dl3/s
 AJ3emBwpU4Sm9mkXlNQZvNlmWj3bN/ogofX/5KQLDgU9VleZBUTXcV+d7+YQ0wOobwi5
 Hn8xkrT/7upo6MtVMne7/TlUDZaLK6xcxNajOzsxuoYYZ6mDqr/k6fHaydLPC7vqr4W3
 F/nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257522; x=1796862322;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FohfavjU+NHkS3+P/QbWcfYFfPuuMUzymePv/PNPnkw=;
 b=X6pSJY/qxK/K7l10ddSxt70zOGntW78uMRSQ8rAC3N278ni2wU//IAi5XGspsy3LKC
 sAJcXbU4qEBtcbpIQVBBU5ohCk633i03Cu92/hYm2Bti/gpm/A5zAHBW2q9XsVh0hjas
 Jzbr3H7oqFBfIVpF7z1UR1Pko/o2cb4qACM6AYY7CBoEkp+a4eeNslZ/IwjUTctmEJFk
 OlC7NCaWfGFZNfgR77viiD3PStgkV47n2z7Yv3HwbuMeQ0wK+gUA1AdqaV70lOooCdOu
 TbtfGmwxkO1M9il4D0zGjAEgyineK0bhQhvX0ZuPF/dDDXjB40iQBb8wB15kwkzUrsd9
 0IzA==
X-Gm-Message-State: APuU4Z/vj6QjIT+qHH67lkgbDsWBPKywZoqeLIzEHjeBcLynj0L24Y9M
 l+2zU8WveNAMQrXDUjyEUbQvYixzTFAYhdTp0rwTYVCyrGyCi+HEPpBCCdiMs7DEYKUfKKWcF8K
 CupZiVfnN3GEaU96L09n58p4ggahsKLDMUAdMLN+99/jdl49fSYG6h/O4eGHbECBYOQ==
X-Gm-Gg: AZFdTZcprcuBOc+U5QNwTNzKhsfC7oyPPcm38PigcGqzWlVihOCH7GxrNrlMw+tZrtB
 428WxCMO3nG8JwOOs0Elb/Z4MLC7McstPPZsT2MrLKbNO3qb7UpI+uAkjMctfzyZh9zCCdzXuId
 VAGGRcSdHa6jXnkPhD9EG24yxZ+00LzMv+CUJuAFeWmeTWiU7IjSMg2M1Gr7qunhS9Y/wE6+rC6
 2z62H+nHMjJiFAkoKJgdFo9L/F7niFhUdJ3YtofYfg3pI5CJE4czBknXwOmlcBLGtqxGkZO3x1M
 hgNrziLBo42hR24lUO5zKSeMHxCtDrmDp7BalmpCSlngcqwilt7cek9M3kZ6S2cvxAEl124FBeV
 w23OPwQ1x5HAAIcfPR+F+pJpesgCvPQXgHNQzUUD6pm6cBe0VGozu1snjyVooCWbrRJQQPi+oaC
 O/iEn1YMRQBvcAjqvzPtzTzw==
X-Received: by 2002:a05:7300:d508:b0:387:3f07:4869 with SMTP id
 5a478bee46e88-3873f075a3dmr1738550eec.37.1796257521293; 
 Wed, 02 Dec 2026 16:25:21 -0800 (PST)
X-Received: by 2002:a05:7300:d508:b0:387:3f07:4869 with SMTP id
 5a478bee46e88-3873f075a3dmr1738499eec.37.1796257520437; 
 Wed, 02 Dec 2026 16:25:20 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm154958860eec.11.2026.12.02.16.25.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:25:19 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH for-12.0 v2 5/6] tests/functional: boot Linux on qcs6490-cdsp
 under minivm
Date: Wed,  2 Dec 2026 16:25:12 -0800
Message-Id: <20261203002513.2619922-6-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203002513.2619922-1-brian.cain@oss.qualcomm.com>
References: <20261203002513.2619922-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAwMSBTYWx0ZWRfX676e6/WXfaum
 XRWskA7oy5tdiVutWwhbE0m+Vs36ctVwT/CkVMUoQOZ80MQEahICg6X+2pF4tXteeeXGh8krTYD
 HmOPKYUE8Uv7mdwCjZejDL59oUpMjBU=
X-Proofpoint-GUID: gsJIBBuBzy3VcRvcVDxDmdTYms6XpPU-
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b10b6f2 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=qC_FGOx9AAAA:8 a=EUspDBNiAAAA:8 a=9eeWqHB3JUT0NawdRMsA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=fsdK_YakeE02zTmptMdW:22
X-Proofpoint-ORIG-GUID: gsJIBBuBzy3VcRvcVDxDmdTYms6XpPU-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAwMSBTYWx0ZWRfX4SLPXeP59pIU
 9Tmqi9sUKa/O6N7wmkRht4qcuU8tJRlBk+wVy0Nrif7NKxgOPWC8F58AxC8gez1JIiFzdVvm6Ig
 0MJyUYM6ghtPnZo17wYrvhJEIZWcOmMQTu60YXhRQsCEecopMF25/9HcQn9c/Bxz9bEETJhNC+R
 blM0SmszFgJq5NrQ7dsOo7xdXuYIv//c8TOuagfJJXPQj75QRiGarmkV/KIUKb23YcGIOG/Nb37
 E9qWHwAP+mbbdgJTTgnnIMxd7KGvXO3//hWTn1Ur6a7wJtkattK9xHRAyQoR8N5h2r3yvnAzbNx
 uxAc2WJ87DSeiL7nfJag+35Vi5/9x0UPw6zeklxMilFxRWculrJPmiKHnICLrNFFKYGJMnJ7BaU
 r3t2rPm52YMQM3QMTyjiAurqrkHpqqpjx6teGZl3aErtMNpXs6WneGvKOIMQkecdoLF4Py96BLh
 YN7Shq7kUqhFSyXYsLA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_07,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030001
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

Qm9vdCB0aGUgSGV4YWdvbiBMaW51eCBrZXJuZWwgYW5kIGluaXRyYW1mcyBvbiBxY3M2NDkwLWNk
c3Agd2l0aAp0aGUgbWluaXZtIGZpcm13YXJlIGFzIC1iaW9zLgoKUmV2aWV3ZWQtYnk6IFBpZXJy
aWNrIEJvdXZpZXIgPHBpZXJyaWNrLmJvdXZpZXJAb3NzLnF1YWxjb21tLmNvbT4KU2lnbmVkLW9m
Zi1ieTogQnJpYW4gQ2FpbiA8YnJpYW4uY2FpbkBvc3MucXVhbGNvbW0uY29tPgotLS0KIHRlc3Rz
L2Z1bmN0aW9uYWwvaGV4YWdvbi9tZXNvbi5idWlsZCAgICAgICAgICB8ICAyICsKIHRlc3RzL2Z1
bmN0aW9uYWwvaGV4YWdvbi90ZXN0X21pbml2bV9saW51eC5weSB8IDU2ICsrKysrKysrKysrKysr
KysrKysKIDIgZmlsZXMgY2hhbmdlZCwgNTggaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAw
NzU1IHRlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi90ZXN0X21pbml2bV9saW51eC5weQoKZGlmZiAt
LWdpdCBhL3Rlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi9tZXNvbi5idWlsZCBiL3Rlc3RzL2Z1bmN0
aW9uYWwvaGV4YWdvbi9tZXNvbi5idWlsZAppbmRleCAzZGQ0MGVkMDQ2My4uMTA5YmFkOGRhOTAg
MTAwNjQ0Ci0tLSBhL3Rlc3RzL2Z1bmN0aW9uYWwvaGV4YWdvbi9tZXNvbi5idWlsZAorKysgYi90
ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vbWVzb24uYnVpbGQKQEAgLTYsNiArNiw3IEBAIHRlc3Rz
X2hleGFnb25fc3lzdGVtX3Rob3JvdWdoID0gWwogICAnc3lzdGVzdHMnLAogICAnaGx4JywKICAg
J21pbml2bScsCisgICdtaW5pdm1fbGludXgnLAogXQogCiB0ZXN0X2hleGFnb25fdGltZW91dHMg
PSB7CkBAIC0xMyw0ICsxNCw1IEBAIHRlc3RfaGV4YWdvbl90aW1lb3V0cyA9IHsKICAgJ3Fjb21f
ZHNwX2Zpcm13YXJlJzogMjQwLAogICAnc3lzdGVzdHMnOiAxODAsCiAgICdobHgnOiAxODAsCisg
ICdtaW5pdm1fbGludXgnOiAzNjAsCiB9CmRpZmYgLS1naXQgYS90ZXN0cy9mdW5jdGlvbmFsL2hl
eGFnb24vdGVzdF9taW5pdm1fbGludXgucHkgYi90ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vdGVz
dF9taW5pdm1fbGludXgucHkKbmV3IGZpbGUgbW9kZSAxMDA3NTUKaW5kZXggMDAwMDAwMDAwMDAu
LjMxOGYzOGE3NWM4Ci0tLSAvZGV2L251bGwKKysrIGIvdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29u
L3Rlc3RfbWluaXZtX2xpbnV4LnB5CkBAIC0wLDAgKzEsNTYgQEAKKyMhL3Vzci9iaW4vZW52IHB5
dGhvbjMKKyMKKyMgQm9vdCBMaW51eCBvbiB0aGUgUUNTNjQ5MCBDRFNQIG1hY2hpbmUgd2l0aCBt
aW5pdm0gYXMgdGhlIGZpcm13YXJlCisjCisjIENvcHlyaWdodCAoYykgUXVhbGNvbW0gVGVjaG5v
bG9naWVzLCBJbmMuIGFuZC9vciBpdHMgc3Vic2lkaWFyaWVzLgorIworIyBTUERYLUxpY2Vuc2Ut
SWRlbnRpZmllcjogR1BMLTIuMC1vci1sYXRlcgorCitmcm9tIHFlbXVfdGVzdCBpbXBvcnQgTGlu
dXhLZXJuZWxUZXN0LCBBc3NldAorZnJvbSBxZW11X3Rlc3QgaW1wb3J0IGV4ZWNfY29tbWFuZF9h
bmRfd2FpdF9mb3JfcGF0dGVybgorZnJvbSBxZW11X3Rlc3QgaW1wb3J0IHdhaXRfZm9yX2NvbnNv
bGVfcGF0dGVybgorCisKK2NsYXNzIE1pbmlWTUxpbnV4VGVzdChMaW51eEtlcm5lbFRlc3QpOgor
ICAgIFJFUE8gPSAnaHR0cHM6Ly9hcnRpZmFjdHMuY29kZWxpbmFyby5vcmcvYXJ0aWZhY3Rvcnkn
IFwKKyAgICAgICAgICAgJy9jb2RlbGluYXJvLXRvb2xjaGFpbi1mb3ItaGV4YWdvbi8yMy4xLjIn
CisgICAgQVNTRVRfS0VSTkVMID0gXAorICAgICAgICBBc3NldChmJ3tSRVBPfS9xY3M2NDkwLWNk
c3Avdm1saW51eCcsCisgICAgICAgICAgICAgICcxOTA4ZTljNjg0ZGY0ZWI0NGQ3MDBjNDA5NmUx
YjJmNzNhZjY2NTJhODc0ZTM3N2NkOGM2YWYwZjU3NjBkNjZhJykKKyAgICBBU1NFVF9JTklUUkQg
PSBcCisgICAgICAgIEFzc2V0KGYne1JFUE99L3FjczY0OTAtY2RzcC9pbml0cmQnLAorICAgICAg
ICAgICAgICAnMmI5NTg5NDViMzhkYjU0MTQ1MDUxZjc2Yjg4NmY0MmRkNWRlZTcwZGIzOTlmNjIy
MmNjYzU0ODA4ZDZiZGQ2YicpCisKKyAgICBkZWYgdGVzdF9xY3M2NDkwX2Nkc3BfbWluaXZtX2xp
bnV4KHNlbGYpOgorICAgICAgICBzZWxmLnNldF9tYWNoaW5lKCdxY3M2NDkwLWNkc3AnKQorCisg
ICAgICAgIGtlcm5lbF9wYXRoID0gc2VsZi5BU1NFVF9LRVJORUwuZmV0Y2goKQorICAgICAgICBp
bml0cmRfcGF0aCA9IHNlbGYuQVNTRVRfSU5JVFJELmZldGNoKCkKKyAgICAgICAgc2VsZi52bS5z
ZXRfY29uc29sZSgpCisKKyAgICAgICAgIyBtaW5pdm0gdGFrZXMgdGhlIHBsYWNlIG9mIHRoZSBI
MiBsb2FkbGludXggZmlybXdhcmUgYW5kIGhhbmRzIHRoZQorICAgICAgICAjIG1hY2hpbmUncyBk
ZXZpY2UgdHJlZSBvbiB0byB0aGUga2VybmVsIGl0IGxvYWRzIGZyb20gLWtlcm5lbC4KKyAgICAg
ICAgc2VsZi52bS5hZGRfYXJncygKKyAgICAgICAgICAgICctYmlvcycsICdoZXhhZ29uX21pbml2
bV9xY3M2NDkwX2Nkc3AnLAorICAgICAgICAgICAgJy1rZXJuZWwnLCBrZXJuZWxfcGF0aCwKKyAg
ICAgICAgICAgICctaW5pdHJkJywgaW5pdHJkX3BhdGgsCisgICAgICAgICAgICAnLWFwcGVuZCcs
ICdjb25zb2xlPXR0eUFNQTAgbWVtPTI0ME0gbHBqPTg5MTI0MDgwIHJkaW5pdD0vaW5pdCcsCisg
ICAgICAgICkKKyAgICAgICAgc2VsZi52bS5sYXVuY2goKQorCisgICAgICAgIHdhaXRfZm9yX2Nv
bnNvbGVfcGF0dGVybihzZWxmLCAnUGxlYXNlIHByZXNzIEVudGVyIHRvIGFjdGl2YXRlIHRoaXMg
JworICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgJ2NvbnNvbGUuJywgZmFpbHVyZV9t
ZXNzYWdlPSdLZXJuZWwgcGFuaWMnKQorICAgICAgICBleGVjX2NvbW1hbmRfYW5kX3dhaXRfZm9y
X3BhdHRlcm4oc2VsZiwgJycsICcjICcpCisKKyAgICAgICAgIyBBbGwgc2l4IGhhcmR3YXJlIHRo
cmVhZHMgYXJlIExpbnV4IENQVXMKKyAgICAgICAgZXhlY19jb21tYW5kX2FuZF93YWl0X2Zvcl9w
YXR0ZXJuKHNlbGYsICducHJvYycsICc2JykKKyAgICAgICAgZXhlY19jb21tYW5kX2FuZF93YWl0
X2Zvcl9wYXR0ZXJuKHNlbGYsICd1bmFtZSAtbScsICdoZXhhZ29uJykKKworICAgICAgICBleGVj
X2NvbW1hbmRfYW5kX3dhaXRfZm9yX3BhdHRlcm4oc2VsZiwgJ3Bvd2Vyb2ZmJywKKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICdSZXF1ZXN0aW5nIHN5c3RlbSBwb3dl
cm9mZicpCisgICAgICAgIHNlbGYudm0ud2FpdCgpCisgICAgICAgIHNlbGYuYXNzZXJ0RXF1YWwo
c2VsZi52bS5leGl0Y29kZSgpLCAwKQorCisKK2lmIF9fbmFtZV9fID09ICdfX21haW5fXyc6Cisg
ICAgTGludXhLZXJuZWxUZXN0Lm1haW4oKQotLSAKMi4zNC4xCgo=

