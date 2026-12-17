Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE48606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ozUupu5N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NWhVZK3o
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0sC-0002gz-VW; Wed, 16 Dec 2026 21:05:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0s9-0002fh-Rf
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:33 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0s7-0008Cb-0W
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:05:33 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNtxRx3670686
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MdASbvZn2u63CJ+RvVNNYL+hRaU8FYJsz73ewAbZUbA=; b=ozUupu5NDYwRTNgU
 Ras1DBpAh144rPb7Bl3WgAPkF24pIXqFke0uEmvW2nNarQeInYDfNqmTXwCGAG3w
 kNlBENW4gRADkOtMeqbLKI5SPp8DaG4dNbS6Y7noyCgZVpooaIGghIBa/X9KTj5H
 mgtVPFYrby0BjoEQRGhZHLlxyFaYD4NJs+TokNQJtPLIQCs4L4bCfu8kLfHKMpJC
 lxr9rAu8bJ1pln4KG1TtntAmq8aBmb6DMyzC0jUQ2/Rl3CCOjkYyQ9bTJcjnZENI
 22jNan0g7e3ep6TEPG4vJiPG2I11ELF4bx0aSzat5ZLZbFtZVSf5irOlhyuYMwQj
 JaTHrQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn1bgk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:29 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38355b03cb8so201364eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473129; x=1798077929; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MdASbvZn2u63CJ+RvVNNYL+hRaU8FYJsz73ewAbZUbA=;
 b=NWhVZK3o2v7bNw+yhEg8gg+tuMeOih9/5lw5a+dp1/T//JLha2APSTfbMRplKHyT16
 3/+ClasXbRu20on9gX3G9tdkMOh6xZWAmj66ytiW6RB5oZbZohbWCZVycrWXmQZ8Xa0L
 csxrHQetet9M3hsKMlL2opkvxL71vujkvkqlfSH8Xzt2eHkC1rMgqbUQ+M05R6yhFKxE
 vC14ZDaDNeK+rYQJ2UqeL5k550HO7Jq9fORNvTdymz+n9emdKEBiu/g5xdT4lcaLYrR+
 PKYRYo7VO2F0F0v6WlBXa0iSbCxgvarKnluvazI+VKMbFDbh4ZIfhaE3LltDeF/dxSv6
 SPMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473129; x=1798077929;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MdASbvZn2u63CJ+RvVNNYL+hRaU8FYJsz73ewAbZUbA=;
 b=I/CP40wflTwruY1spH6Y4xTz2IL6eA3LCa2c2+ANyzTipFkEVFfi86nozXVwhXN3nC
 XhqwESnouD+Ltm0SD1PgfgE3D1DXHECjQhndgmKbBynrsiYq62bnpQRvfC1frmX762MX
 bUJyRT1XSXZ1E8xtiUGI/xufmVpC5zKjUXPiA7ORwMozQtwwp7ri3vdHPNnd2Ho2b3da
 GieyqmUSfjJ19Y0TNI/Sp6kw1YDYuxXmzH1TTNJ1Ujp6Eh2HOaBvNDbfyEyb1eyPQvg6
 3pp/9xzbQrTFjcX2u5g/Z9P4AAfrNg8G7p1EXc1zR66o+OxHWDdIjTWZUMd5jam8/7Cr
 DqkA==
X-Gm-Message-State: AB4q+uFAK7LPDrUdN8VgVrSBziXVU8CR3iRl2l7Hyvyhd+upDVjicLsp
 XnNiQWeb7nGT/2GKVxKS7PUr8QSwJkVdd2PVRijoO6XSgCJodPstT8glWNdUSGXjHsaeV6VfkIx
 j7bJMHmSlS3mbd6+tC8ENG/5XrrTcgOEjZpXfyQcM6UUvyDa/V2beWnUqAg36YHDk0g==
X-Gm-Gg: AZFdTZfam9yBOpR76W8oOY5+SDbffOm+Xo7Cfxge0rLw2b1mgfaUjmFmdd947fPZ3NJ
 nJM/h9+fbw/hj+XyLapQlyYmRdMaoolQwI/toBhCweveJqsj6rfdUIAzdS4oBk4qmJlFS1kvN2K
 UzI5bEZglm4mdLHcVwHW0alf10DZbsFnks+6Ggm+I9VabbxajAc03Gw5nzWVfjeRYmFRl1S632i
 oYjADsqt7V210pjjanCawdd1cJfkWp9n6oEGwlbTBa1u1kqivdQE8ReVjy34FDszbLMpUhg99uZ
 39AstqQvi83+zxGCzXyrPSWptL7o6PDSVycPna4mX99AE40fIbnw6qn617ti1mcYWgq6DvQ6Fyw
 TRNt0Hg7b5Yq60xDlllmyR6HNtXcURjFK6PaztYU+6Uj9lFf0/uCRoeCcjDF5TpyBs48tvYRyPE
 ntH5OWftxMuCQQaodC9WhlNupsmDKkv2im
X-Received: by 2002:a05:7300:6da2:b0:387:52b8:e54f with SMTP id
 5a478bee46e88-38a7259458cmr271925eec.10.1797473128520; 
 Wed, 16 Dec 2026 18:05:28 -0800 (PST)
X-Received: by 2002:a05:7300:6da2:b0:387:52b8:e54f with SMTP id
 5a478bee46e88-38a7259458cmr271900eec.10.1797473128032; 
 Wed, 16 Dec 2026 18:05:28 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:27 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PULL 09/35] tests/tcg/hexagon: fix the qf32 test of qfloat_v81 with
 some compilers
Date: Wed, 16 Dec 2026 18:04:37 -0800
Message-Id: <20261217020503.579134-10-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: h-Tqipj3mt5OgcI6SehxTVQaLOJM2XAY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwNyBTYWx0ZWRfXy77ytv0buqLh
 dFvGQvhWSpNl/pnzWqpuo9XlYxsv7NIKmSodEnY/CKLgf5b4b6LFONUhxPEebQxjcTCH/zUoPPO
 pcwsqmuEreow8f+ZDEkaWm+Djvm9SpNb08DR5N2HklkDK7iCbI7PyxKc5z/EJiClzgrAM+NP4cf
 hgkvNr8ew2m6MHFZuoPQFIcKGYZcnrgz9vMp5hoDQ1MtRT+q2+PnN5DDbe1gPbw5ajTl3DdL/S+
 Rxyr86P0KYHemfQWt3ELfDH6CdNX0jDV5T5BzxtVGVDgmG/pxqUzuxtLw3QOCJMckIDNkfXB9KB
 MCMCjvfypvuSwuUcS0Uk48sHf1/pff0CNEOhg3saCoYKV/ehUUCdmtYxn7A+l5j+BOSEnMtenGr
 OPnYrDPveEcz9dzFz+AEbXUNpuKXOYtY+V4cfTzaXCPTvHA8MZNm8oy06uYEe5O3pS202jkM2NQ
 JAxNG1+aH242MMa3WGQ==
X-Proofpoint-GUID: h-Tqipj3mt5OgcI6SehxTVQaLOJM2XAY
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwNyBTYWx0ZWRfX5GHZXSKG+M89
 uj9oEEOw8k4gtOH7+L+O9cTbpPK7mv7UO7VPPUSS2tEaS/QHrUdSEqL9cqPjQhI9mMDjMxXzHfy
 8Gc5AFX6j5IsXzHPdDtvpk6Ajg1tJnQ=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b234369 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=bKiA2-QiZmzTL3Ws:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=1ohusnvi03XD0cyPVmEA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170007
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

U29tZSBjb21waWxlcnMgY29weSB0aGUgSFZYX1ZlY3RvclBhaXIgYmV0d2VlbiB0aGUgbXVsdGlw
bHkgYW5kIHRoZQpjb252ZXJzaW9uLCB3aGljaCBicmVha3MgdGhlIHFmIHZhbHVlcy4gIERvIGJv
dGggaW4gb25lIGFzbSBzdGF0ZW1lbnQuCgpSZXZpZXdlZC1ieTogUGllcnJpY2sgQm91dmllciA8
cGllcnJpY2suYm91dmllckBvc3MucXVhbGNvbW0uY29tPgpTaWduZWQtb2ZmLWJ5OiBCcmlhbiBD
YWluIDxicmlhbi5jYWluQG9zcy5xdWFsY29tbS5jb20+Ci0tLQogdGVzdHMvdGNnL2hleGFnb24v
cWZsb2F0X3Y4MS5jIHwgMjAgKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAx
NSBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3Rlc3RzL3RjZy9o
ZXhhZ29uL3FmbG9hdF92ODEuYyBiL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYwppbmRl
eCAxYjIyMzk0MjhiNi4uM2E2NmFjNmU5NWEgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3RjZy9oZXhhZ29u
L3FmbG9hdF92ODEuYworKysgYi90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMKQEAgLTEz
MywxMyArMTMzLDIzIEBAIHN0YXRpYyB2b2lkIHRlc3RfcWZfbmVnYXRpdmVfcG93ZXJfb2ZfdHdv
KHZvaWQpCiAgICAgY2hlY2tfb3V0cHV0X3coX19MSU5FX18sIDEpOwogfQogCisvKgorICogVGhl
IHFmMzIgcGFpciBtdXN0IGdvIGZyb20gdGhlIG11bHRpcGx5IHRvIHRoZSBjb252ZXJzaW9uIHdp
dGhvdXQgdGhlCisgKiBjb21waWxlciBjb3B5aW5nIG9yIHNwaWxsaW5nIGl0OiBhIGNvcHkgb2Yg
YSBxZiByZWdpc3RlciBpcyBub3QgYSBxZiB2YWx1ZQorICogYW5kIHNvbWUgY29tcGlsZXJzIGNv
bnZlcnQgaXQgdG8gc2YgYXJvdW5kIHRoZSBjb3B5LCB3aGljaCBnaXZlcyBhCisgKiBkaWZmZXJl
bnQgcmVzdWx0LgorICovCiBzdGF0aWMgdm9pZCB0ZXN0X3FmMzJfYmZfY29udmVyc2lvbih2b2lk
KQogewotICAgIEhWWF9WZWN0b3Igb25lID0gUTZfVl92c3BsYXRfUigweDNjMDAzYzAwKTsKLSAg
ICBIVlhfVmVjdG9yUGFpciBxZiA9IFE2X1dxZjMyX3ZtcHlfVmhmVmhmKG9uZSwgb25lKTsKLSAg
ICBIVlhfVmVjdG9yIHJlc3VsdCA9IFE2X1ZiZl9lcXVhbHNfV3FmMzIocWYpOwotCi0gICAgbWVt
Y3B5KG91dHB1dCwgJnJlc3VsdCwgc2l6ZW9mKHJlc3VsdCkpOworICAgIGFzbSB2b2xhdGlsZSgK
KyAgICAgICAgInIwID0gIzB4M2MwMDNjMDBcbiIKKyAgICAgICAgInYwID0gdnNwbGF0KHIwKVxu
IgorICAgICAgICAidjM6Mi5xZjMyID0gdm1weSh2MC5oZiwgdjAuaGYpXG4iCisgICAgICAgICJ2
NC5iZiA9IHYzOjIucWYzMlxuIgorICAgICAgICAidm1lbXUoJVtvdXRdKSA9IHY0XG4iCisgICAg
ICAgIDoKKyAgICAgICAgOiBbb3V0XSAiciIoJm91dHB1dFswXSkKKyAgICAgICAgOiAicjAiLCAi
djAiLCAidjIiLCAidjMiLCAidjQiLCAibWVtb3J5Iik7CiAgICAgZm9yIChpbnQgaSA9IDA7IGkg
PCBNQVhfVkVDX1NJWkVfQllURVMgLyAyOyBpKyspIHsKICAgICAgICAgZXhwZWN0WzBdLnVoW2ld
ID0gMHgzZjgwOwogICAgIH0KLS0gCjIuMzQuMQoK

