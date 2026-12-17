Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F039606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UXNKfLHZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NY2iZJ8z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0tA-0003U4-58; Wed, 16 Dec 2026 21:06:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sm-0002xq-4w
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:16 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sk-0001wS-7B
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:11 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNuVnL2547101
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 qcppdkim1; bh=fr5w914c9Ck2JDmEm1ON30kP262YdOLx9fczot9z6/M=; b=UX
 NKfLHZxPhqIUPl+rxj+OjbnwQIFS4DKMjWrvgBAyQNatZ72ukuxb5h1aQln790MX
 ORpbBL7HJkepfNDwirOjCfXl9a0vobTKocLcVp0Io9jmFadMWnI3gx8nOsIb3wZF
 StaaWK9upbsOLx0Z60+ymhx6i+8J2KuQQ9KrNsfpA2jiCHsZM/6+GE8OogwJOw84
 bsP0sI0v73O8Xw4oOV68ZJ/EktlehqakmbZvlTf0EcMgI6w93Uxv+QrkRkfkZNsZ
 oeRtKWq5Pu3DPcguVZuc6JypJEm69XfrOegSjQ/0Mb5uVs7W5iM5EvDunVpAd8iq
 3ORFF83ClE/l9PC20wwQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c9js2-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:59 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386c3309469so337978eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473158; x=1798077958; darn=nongnu.org;
 h=content-transfer-encoding:content-type:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=fr5w914c9Ck2JDmEm1ON30kP262YdOLx9fczot9z6/M=;
 b=NY2iZJ8zHLBgvzAPjW8F7m3308tw170sBiguXnl49uBF4zk7GQVm7wquuw4Dlodkae
 NLUH/a5/8Nr052K6nqUy9BkEbgGRwYkIxHOmdw3SR8K05jpJzqQQijGp1YtGTOOsBNo2
 8FaRFggbMr+AYm6iQ458SoI8q4ZD5bGCw/v7vSJJPuU1IxgKmPP+ozYin+uYtsnx+WzM
 TL7hdSZEQWFKJ02vSSHAFVMp+1I4hNOH4QDHS5ypYE67w1M5Vjm7rPEJAv0vmjjAR3bS
 Ge69Z0nwpSmUQMcEoHsc+xqAzTBHnrNgxCMxp/apd4FZnSUL6h4cvt4NUXaotrJ6Ct68
 kndQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473158; x=1798077958;
 h=content-transfer-encoding:content-type:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fr5w914c9Ck2JDmEm1ON30kP262YdOLx9fczot9z6/M=;
 b=E7G1l7jhaWL2ZV9P+GBu70+u/spqqIWFjX3NkqaITuGT9AjcwYdJqywQeZj8V8kb3V
 U1Vgg5y+77Qt1yw9OeT6naphSOz50Ee9h01CfK4r+cHUrvmlWKJmrXJ23dtJCC4LcWCF
 LyJAdNkOdVSjms/1WYM0UgUUhn59flIaZPCy7NT7OL2pDiSWTRCO8zN6BySCZLJ8L8F8
 bBNqXF8s2IyuJs5jxkcB2EcSXcspx0+f9AUs2PW2AkJ9W9lOylgOt09QCMNvQHNCzHpY
 76HnqHiCqMxgKaBhBFd2UADOCwXA6mX5DAr7pWWBwWRXSRRxGPI2iymO5HR30UCBrHR4
 l7Xw==
X-Gm-Message-State: AB4q+uEICynlt760wHV/Rh/Gt33K3BLl6WNjR9USb9HBsQFVTopndJxX
 SaQaUuAk/A+KrJnV8/fcv0KCiRyrgR9aEX2E4ANnCjHAvwOb7lBv7FNz/j0FobMl9wUTFporvn1
 PuKl5M+v36b/LifM8iJ2rMIJ3SGSnkpNBdu9414n/8qItVmz5EN5KMlm65smHy/oxvw==
X-Gm-Gg: AZFdTZd5XpUN+VHcLxXLwMlLVkNNp0wS6d0GROPa9/XN+35FYKvpC1siCVFLTwYvSJh
 gyiq/JLBbNBmpmCdWDkPeHlMaaMnNB0Q1ppJGDinZh3h9yPIQ760M41wsjjCNLlpP/S9Ng0rW6I
 FP94AgLGoKtOnUK8ea8NuHy5eTOwQ8D689P1GTb6vpmMhh+Rzb+ZpqXig3uTcoYLcfXORaIaBIa
 lhMTgfUMb/CGhb2XOiZgq6JpO0116Yt9OH+r94g3woooGe2+5ouLCshqxrES14DGozKT/xe7R3q
 47dD7D1P9d52820F56yb2r7xQ4S+/gK2K3o1RRlzEV10RxW/J42tBi2nAKR66neVog3GTg0PV7i
 Ig/WVCadV4otEUN/thhbAu3JebOVhYAUnFgFwDMs0RkQVo/KbMLUW2Z3i6w0qT3vKziRO6Zl0bI
 x8uM23iKOdeSkadTVgDUcj/TT+q7sYYRxh
X-Received: by 2002:a05:7300:a194:b0:384:df31:69fd with SMTP id
 5a478bee46e88-38a7262c7dcmr263061eec.14.1797473157991; 
 Wed, 16 Dec 2026 18:05:57 -0800 (PST)
X-Received: by 2002:a05:7300:a194:b0:384:df31:69fd with SMTP id
 5a478bee46e88-38a7262c7dcmr263028eec.14.1797473157351; 
 Wed, 16 Dec 2026 18:05:57 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:55 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Ani Sinha <anisinha@redhat.com>
Subject: [PULL 26/35] dump: let targets set e_flags in the ELF core header
Date: Wed, 16 Dec 2026 18:04:54 -0800
Message-Id: <20261217020503.579134-27-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-GUID: 5Pa7pWKYUNLNHqSseSv0_kWp0TLQrx-P
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b234387 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8 a=d927mnl5WceuBYyLXBcA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX/0Pve5fV1cWE
 VGul5QixFi13ZPcjdotWWGRwRKXZjQ0wPi4Td5jVrhNqTsQNSSiXeKI0xunGKFfS/VhF4/vMR8j
 A7jSGMQ8FNNYVh98D7BHwHTBrCccNbg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfXyWTYww4Y40oa
 X6o+TvvVV2RjWYQ59lO50S7IaECuEJqTLe+gmmii+ATsPe+Nv57ckGy1+1B0rX+HpZMx0sCJh6L
 LdCklvULssvAgwcPCK+vfAvnMHAlfNllpJ3y/rdz6pGUXsz75loCiRIuTfderjkukhJksXijasM
 gZcZThyyKHF8JRJ2Oknfuxd/mwy1ScQSRHt9Zj2KjtHumIP+aA8mgYsqu4CnNPw7DRDaKC8oOAt
 cGQk1JWyc27S9LiQLvj/Np8JEm8wft3WnPF/yhp8SCk2fjhw89W60FKINEnQR5EHVwetR3tPCuC
 wG7W07IdM2iJbVSUGT4PipwAm8Lsttt3hsd6qY4Uo6SRWV/gS3ThspFIUmPT4b5g4fS9Jn7ir8g
 qEx2tg+vTPYjAln4xkihwX0XW7PoUQpvDKM/nhVFVyMtVynbD1bPbADgyvoxRnrzHPSbgdL6LAp
 RFVysvOTwTVE/XXLUEQ==
X-Proofpoint-ORIG-GUID: 5Pa7pWKYUNLNHqSseSv0_kWp0TLQrx-P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
LnF1YWxjb21tLmNvbT4KUmV2aWV3ZWQtYnk6IE1hcmMtQW5kcsOpIEx1cmVhdSA8bWFyY2FuZHJl
Lmx1cmVhdUByZWRoYXQuY29tPgpTaWduZWQtb2ZmLWJ5OiBCcmlhbiBDYWluIDxicmlhbi5jYWlu
QG9zcy5xdWFsY29tbS5jb20+Ci0tLQogaW5jbHVkZS9zeXN0ZW0vZHVtcC1hcmNoLmggfCAxICsK
IGR1bXAvZHVtcC5jICAgICAgICAgICAgICAgIHwgMiArKwogMiBmaWxlcyBjaGFuZ2VkLCAzIGlu
c2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9pbmNsdWRlL3N5c3RlbS9kdW1wLWFyY2guaCBiL2lu
Y2x1ZGUvc3lzdGVtL2R1bXAtYXJjaC5oCmluZGV4IDg2YjlhZTE1YjZhLi5mNDJlMGU0OGNmNSAx
MDA2NDQKLS0tIGEvaW5jbHVkZS9zeXN0ZW0vZHVtcC1hcmNoLmgKKysrIGIvaW5jbHVkZS9zeXN0
ZW0vZHVtcC1hcmNoLmgKQEAgLTE4LDYgKzE4LDcgQEAgc3RydWN0IEFyY2hEdW1wSW5mbyB7CiAg
ICAgaW50IGRfbWFjaGluZTsgICAgICAgICAgIC8qIEFyY2hpdGVjdHVyZSAqLwogICAgIGludCBk
X2VuZGlhbjsgICAgICAgICAgICAvKiBFTEZEQVRBMkxTQiBvciBFTEZEQVRBMk1TQiAqLwogICAg
IGludCBkX2NsYXNzOyAgICAgICAgICAgICAvKiBFTEZDTEFTUzMyIG9yIEVMRkNMQVNTNjQgKi8K
KyAgICB1aW50MzJfdCBkX2ZsYWdzOyAgICAgICAgLyogTWFjaGluZS1zcGVjaWZpYyBlX2ZsYWdz
IG9mIHRoZSBFTEYgaGVhZGVyICovCiAgICAgdWludDMyX3QgcGFnZV9zaXplOyAgICAgIC8qIFRo
ZSB0YXJnZXQncyBwYWdlIHNpemUuIElmIGl0J3MgdmFyaWFibGUgYW5kCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAqIHVua25vd24sIHRoZW4gdGhpcyBzaG91bGQgYmUgdGhlIG1heGlt
dW0uICovCiAgICAgdWludDY0X3QgcGh5c19iYXNlOyAgICAgIC8qIFRoZSB0YXJnZXQncyBwaHlz
bWVtIGJhc2UuICovCmRpZmYgLS1naXQgYS9kdW1wL2R1bXAuYyBiL2R1bXAvZHVtcC5jCmluZGV4
IDZiNTY4NTE2OTYwLi5kYjI5ODNjMjQ2MyAxMDA2NDQKLS0tIGEvZHVtcC9kdW1wLmMKKysrIGIv
ZHVtcC9kdW1wLmMKQEAgLTE1Nyw2ICsxNTcsNyBAQCBzdGF0aWMgdm9pZCBwcmVwYXJlX2VsZjY0
X2hlYWRlcihEdW1wU3RhdGUgKnMsIEVsZjY0X0VoZHIgKmVsZl9oZWFkZXIpCiAgICAgZWxmX2hl
YWRlci0+ZV90eXBlID0gY3B1X3RvX2R1bXAxNihzLCBFVF9DT1JFKTsKICAgICBlbGZfaGVhZGVy
LT5lX21hY2hpbmUgPSBjcHVfdG9fZHVtcDE2KHMsIHMtPmR1bXBfaW5mby5kX21hY2hpbmUpOwog
ICAgIGVsZl9oZWFkZXItPmVfdmVyc2lvbiA9IGNwdV90b19kdW1wMzIocywgRVZfQ1VSUkVOVCk7
CisgICAgZWxmX2hlYWRlci0+ZV9mbGFncyA9IGNwdV90b19kdW1wMzIocywgcy0+ZHVtcF9pbmZv
LmRfZmxhZ3MpOwogICAgIGVsZl9oZWFkZXItPmVfZWhzaXplID0gY3B1X3RvX2R1bXAxNihzLCBz
aXplb2YoKmVsZl9oZWFkZXIpKTsKICAgICBlbGZfaGVhZGVyLT5lX3Bob2ZmID0gY3B1X3RvX2R1
bXA2NChzLCBzLT5waGRyX29mZnNldCk7CiAgICAgZWxmX2hlYWRlci0+ZV9waGVudHNpemUgPSBj
cHVfdG9fZHVtcDE2KHMsIHNpemVvZihFbGY2NF9QaGRyKSk7CkBAIC0xODQsNiArMTg1LDcgQEAg
c3RhdGljIHZvaWQgcHJlcGFyZV9lbGYzMl9oZWFkZXIoRHVtcFN0YXRlICpzLCBFbGYzMl9FaGRy
ICplbGZfaGVhZGVyKQogICAgIGVsZl9oZWFkZXItPmVfdHlwZSA9IGNwdV90b19kdW1wMTYocywg
RVRfQ09SRSk7CiAgICAgZWxmX2hlYWRlci0+ZV9tYWNoaW5lID0gY3B1X3RvX2R1bXAxNihzLCBz
LT5kdW1wX2luZm8uZF9tYWNoaW5lKTsKICAgICBlbGZfaGVhZGVyLT5lX3ZlcnNpb24gPSBjcHVf
dG9fZHVtcDMyKHMsIEVWX0NVUlJFTlQpOworICAgIGVsZl9oZWFkZXItPmVfZmxhZ3MgPSBjcHVf
dG9fZHVtcDMyKHMsIHMtPmR1bXBfaW5mby5kX2ZsYWdzKTsKICAgICBlbGZfaGVhZGVyLT5lX2Vo
c2l6ZSA9IGNwdV90b19kdW1wMTYocywgc2l6ZW9mKCplbGZfaGVhZGVyKSk7CiAgICAgZWxmX2hl
YWRlci0+ZV9waG9mZiA9IGNwdV90b19kdW1wMzIocywgcy0+cGhkcl9vZmZzZXQpOwogICAgIGVs
Zl9oZWFkZXItPmVfcGhlbnRzaXplID0gY3B1X3RvX2R1bXAxNihzLCBzaXplb2YoRWxmMzJfUGhk
cikpOwotLSAKMi4zNC4xCgo=

