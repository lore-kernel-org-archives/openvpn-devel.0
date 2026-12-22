Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9193E606A31A
	for <openvpn-devel@archiver.kernel.org>; Tue, 22 Dec 2026 19:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=Z1mhJx4r;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=HfjJU5nH;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=TnxESCfD;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=E1ZQ3sGM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZGeZ9S2/v8pzRUmtgmOSJmVoYLpPLa3rlumeWveXC+k=; b=Z1mhJx4rd6yFqjLCpRFDa1Qsoi
	j8taeo6rf7ZI1A4CUNt1hxfFyx4aGP/s8Ak356YruwH5yyvrjd8MFOaloijPyJlRRJz9tKoLIw5H7
	ng2UNyhXNvIQ+ekUEjba+y4betZmkDVKvQHZglrMx0J9jmbhHB+EIbdx7aWmOuyqKqq4=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xg5Oc-000000003LH-3D3g;
	Tue, 22 Dec 2026 19:19:38 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xg5Ob-000000003LB-0SAc
 for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 19:19:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4bt7H2OdvZr5KvOuxiIu9g6IpI2tpF2iNFOfLrV419s=; b=HfjJU5nHd9QyDugShOfAWxjJpP
 b8Oi7OWv1VEM5b4hWLegRm/g2MmVj6Pc/mmMW0gVAoizdGN6ISHbSaQTyTe95ywRhkWrTEKqG/wAf
 zmOLDNmmvr110WsJKyMJJjZJ0tDbTg0Ydi3TvgL5rCwMmRCftOEruehpbiTh9he3m8ks=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=4bt7H2OdvZr5KvOuxiIu9g6IpI2tpF2iNFOfLrV419s=; b=TnxESCfDpm8I8E/boZc8yZ989u
 OR1bLhB4FMkfIHgIQGN1SQsIYtGASiiw50jb8TCiYceG9ibNgxH0urmwD9C6cX8SnGBx3lnlYoKRg
 jPivEAjBvVYlPQR7QlzCnL5fybJhrGazPFZP8jZuqf4vCOv1vvaFSE2OOrD1UnhkiQl4=;
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xg5OZ-000000003m8-36KV for openvpn-devel@lists.sourceforge.net;
 Tue, 22 Dec 2026 19:19:37 +0000
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bdb38d83adso8696085e9.3
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 22 Dec 2026 11:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1797967169; x=1798571969; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=4bt7H2OdvZr5KvOuxiIu9g6IpI2tpF2iNFOfLrV419s=;
 b=E1ZQ3sGM9aCO2RNosBV5ggPZpFUdYu7oRr61LE5aDfuOugY2GVV3OwWIipgvKD4OwD
 zIy4FIjWrxM6HWc9MS27CMbbCqIgq45ZZhUAyZoisa7tU2Dzw1Jicv3ANFRYN3wZusyY
 xeh7pB1xNTioY6u8U3OmHhlvEVim7QtDCOOJ3b/KQi2now4SOM/2P4T6CoYP4ZLyRHeN
 DVhHR32//OWNpYzpdiqEeFXgKIxhENq/20/GqnsqxjwcmBjAHvi7FdSRTgWCeU5Cm6eD
 BxUBN847Bw7gc8U7WnfGlBYPnlMnXDcO1yWMy9dOHKs/GoUMfhwXg6iuBKx4SOn9iRhO
 VeNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797967169; x=1798571969;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4bt7H2OdvZr5KvOuxiIu9g6IpI2tpF2iNFOfLrV419s=;
 b=bui56kXa/V4IOO25gk+dBOFRQCSMfE4ooImFUl9+7xSPiLhAkAQt8Gfg1ZvBWol/Tc
 GpS1P3GRqXFshhGilbYzY9UGiIy93QbU6dO2ywxNr49JKQ8TgrZzkuxGiJe8qe5Y6B0D
 eAH0zDGJbKqwNhvW2P0ruIhbwNlpo4XGwzH2MDSj04MJkS8nwABbByau9GHx/dWR/EnO
 Q0iXZl8fRoxdzm/i+p53+wGvu7diDdkdNcItJ03Nt8Md7Q3CvXXcXtelSn3udQDwNYBl
 0FVIuaZxOf0D14quXooDARgCzjuh2lROWiSD+pFG5swciknzAEjJ29d5+vAntszt8fpJ
 gsYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGozhGTJsEXr+wkZgvslJ9Wu0WozDQBUJbAEcGin4C0CVwJkov8uX2JjCGMMT2n77Ow7jnlkz3Tqb7jGwyc@lists.sourceforge.net
X-Gm-Message-State: AB4q+uGBUyEEWitaPtO3gL6gsj4pZp0g7lfWdnosLP8FFr13dRbk2Ivw
 HCdFDUPiobFlkq/cdBEosRd5QznHL8B7rasAjFOx5vKAJ4plR/A7mwzkYpg5qHnb22GmccTORar
 qVp8sfZjkIh8kWnoFnZYCzb5ninLlwQ9fjCAuNmrHzLQBy76znUpyDR2sfOgh1oO+bbn7
X-Gm-Gg: AZFdTZfDWxTeYQE/9iV6fIjExUClEilPCCmEOwyhx7HI4qP2NYWmMfmM0BS5vTO3cko
 ktjlVSfKGiEu94Sbqt8lOtrDrDWiC1ZBcGqznLLYNf/YllYXZu1XZHpmTbFWaxKx5KXTY4cSMnS
 3VZ66YthS/1TnzRH+5SF/WBoaimKs759DVmeBQWWNXcuGHhKs7TDviL66SGrIBstKzzALsNhze+
 NkvdcDrV1c5o6GP3VV8RMHmTCJPIAX0CEe1Vjx2FpkqNz88iaPDGdonb/oIkhbOP0QrYhXzyX6A
 aqSJ359jOIfK1KvPjGT/3aK0jcKWXwYnnnS+0pAAm+u4oode3aCo20vKV1DNl9pUwGubtWpcXnW
 ZjMFdW9ZpmJVO7T1NP8Z+8rAZCy7tkNXLaXsPVVAHpHhFwDbo3URXCg1dAQXH9hneDljN5i9VXI
 dJzWTo8MFaQDHKeB/XC2AZQZdLA2l7QZ6B+zlUWKN+r0GtcKb+DS/KyrS8pbGO1fnFUZG65Vft/
 4OUX8Dq+/LKaafRUex6SoNh1K/yJCxwAzLjXTmxLdOF5Xz/EBGvLblJhUC06w5ho5EOFnKc1BpT
 W74teez5KMJXHTdbgnBtVP+24ITjHJUmX+oRmZ/tTFAmVUDWbVq8twqSBlzPmxnHfScSpSdUy3h
 DtL7t/mtLZFp7JdSPsjLjzNX0j34qSailTu8Af6YY47MbLRlWcfiRe0y0w4AACDvwqTe+uGocyj
 J6eKlWyAOGo8C+xX1zrY7OJh+P7QqFu8WiZBPDiHU=
X-Received: by 2002:a05:600c:620b:b0:4bb:7347:d5df with SMTP id
 5b1f17b1804b1-4bdcf8bfb23mr62778385e9.13.1797967168960; 
 Tue, 22 Dec 2026 11:19:28 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4edd25sm310796245e9.11.2026.12.22.11.19.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 11:19:28 -0800 (PST)
X-Google-Original-From: "Steffan Karger (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 22 Dec 2026 19:19:27 +0000
To: Lev Stipakov <lstipakov@gmail.com>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 36
X-Gerrit-Change-Id: I375a41749060b7d006647bc27002c55436c8a8bb
X-Gerrit-Change-Number: 1748
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/1748?usp=email>
X-Gerrit-Commit: c2b9ecad3bc3556944c18f75ab4f1809c1ffe5ed
X-Gerrit-Comment-Date: Tue, 22 Dec 2026 19:19:27 +0000
In-Reply-To: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
References: <gerrit.1782719911000.I375a41749060b7d006647bc27002c55436c8a8bb@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzgyNzE5OTExMDAwLkkzNzVhNDE3NDkwNjBiN2QwMDY2NDdiYzI3MDAyYzU1NDM2YzhhOGJiQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <b995fab5a1fd133c7b385954c998875f01a3df6a-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xg5OZ-000000003m8-36KV
Subject: [Openvpn-devel] [M] Change in openvpn[master]: probe: Measure probe
 RTT and add max-latency-diff to --server-probe
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Steffan Karger \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: steffan@karger.me, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, ralf@mandelbit.com, lstipakov@gmail.com
Cc: "Steffan Karger \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============2509503044872876041=="
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2509503044872876041==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="EEg46hjTBFg="; charset=UTF-8

--EEg46hjTBFg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=
=2E

Steffan Karger has posted comments on this change by Lev Stipakov=2E (=
 https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail )

Change subj=
ect: probe: Measure probe RTT and add max-latency-diff to --server-probe
=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 36=
: Code-Review-1

(4 comments)

File src/openvpn/options=2Eh:

https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1748/comment/2b12804f_5ff8d348?usp=3Demail :
=
PS36, Line 346:     int server_probe_latency_margin; /* --server-probe max-=
latency-diff in ms, or -1 */
Why latency_margin instead of max_latency_diff=
? (Or the other way around, either, way, using one name would be nice=2E)

=

File src/openvpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/=
1748/comment/ce40f962_2460ac7e?usp=3Demail :
PS36, Line 163:     "         =
         connecting and try them best-first=2E\n"
Can we have the max-laten=
cy-diff unit (ms) in here? Most other options also say e=2Eg=2E "n seconds"=
=2E


File src/openvpn/probe_client=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/=
openvpn/+/1748/comment/3c5f0982_bb0a0af4?usp=3Demail :
PS36, Line 211:     =
p->sent_at =3D run->last_send;
We'll be using this to measure ms difference=
s, but a wall clock might jump and it looks like the compat version of open=
vpn_gettimeofday() (MSVC builds) is based on GetTickCount(), which is 10-16=
 ms resolution (see https://learn=2Emicrosoft=2Ecom/en-us/windows/win32/api=
/sysinfoapi/nf-sysinfoapi-gettickcount)=2E

Should we use monotonic high-re=
solution clocks here? (e=2Eg=2E QueryPerformanceCounter() on Windows, clock=
_gettime(CLOCK_MONOTONIC) on the nicer OSes)


https://gerrit=2Eopenvpn=2En=
et/c/openvpn/+/1748/comment/7d00207b_d277b5b2?usp=3Demail :
PS36, Line 369:=
             openvpn_gettimeofday(&arrival, NULL);
Same as above: high-reso=
lution monotonic clock?



-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/1748?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I375a41749060b7d006647bc27002c55436c8a8bb
Gerrit-Change-Number: 1748=

Gerrit-PatchSet: 36
Gerrit-Owner: Lev Stipakov <lstipakov@gmail=2Ecom>
Ger=
rit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Ra=
lf Lici <ralf@mandelbit=2Ecom>
Gerrit-Reviewer: Steffan Karger <steffan@kar=
ger=2Eme>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet=
>
Gerrit-Attention: Ralf Lici <ralf@mandelbit=2Ecom>
Gerrit-Attention: Lev =
Stipakov <lstipakov@gmail=2Ecom>
Gerrit-Attention: Arne Schwabe <arne-openv=
pn@rfc2549=2Eorg>
Gerrit-Comment-Date: Tue, 22 Dec 2026 19:19:27 +0000
Gerr=
it-HasComments: Yes
Gerrit-Has-Labels: Yes

--EEg46hjTBFg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Lev Stipakov, Ralf Lici=2E </p>
<p>Stef=
fan Karger has posted comments on this change by Lev Stipakov=2E</p><p>Patc=
h set 36:<span style=3D"border-radius: 3px; display: inline-block; margin: =
0 2px; padding: 4px;background-color: #ffd4d4;">Code-Review -1</span></p><p=
><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail">Vi=
ew Change</a></p><p>4 comments:</p><ul style=3D"list-style: none; padding: =
0;"><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/options=2Eh:</=
p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; paddi=
ng: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=
=2Eopenvpn=2Enet/c/openvpn/+/1748/comment/2b12804f_5ff8d348?usp=3Demail">Pa=
tch Set #36, Line 346:</a> <code style=3D"font-family:monospace,monospace">=
    int server_probe_latency_margin; /* --server-probe max-latency-diff in =
ms, or -1 */</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; =
word-wrap: break-word;">Why latency_margin instead of max_latency_diff? (Or=
 the other way around, either, way, using one name would be nice=2E)</p></l=
i></ul></li><li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/option=
s=2Ec:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: =
0; padding: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748/comment/ce40f962_2460ac7e?usp=3De=
mail">Patch Set #36, Line 163:</a> <code style=3D"font-family:monospace,mon=
ospace">    &quot;                  connecting and try them best-first=2E\n=
&quot;</code></p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-w=
rap: break-word;">Can we have the max-latency-diff unit (ms) in here? Most =
other options also say e=2Eg=2E &quot;n seconds&quot;=2E</p></li></ul></li>=
<li style=3D"margin: 0; padding: 0;"><p>File src/openvpn/probe_client=2Ec:<=
/p><ul style=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padd=
ing: 0 0 0 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/1748/comment/3c5f0982_bb0a0af4?usp=3Demail">P=
atch Set #36, Line 211:</a> <code style=3D"font-family:monospace,monospace"=
>    p-&gt;sent_at =3D run-&gt;last_send;</code></p><p class=3D"blocks" sty=
le=3D"white-space: pre-wrap; word-wrap: break-word;">We&#39;ll be using thi=
s to measure ms differences, but a wall clock might jump and it looks like =
the compat version of openvpn_gettimeofday() (MSVC builds) is based on GetT=
ickCount(), which is 10-16 ms resolution (see https://learn=2Emicrosoft=2Ec=
om/en-us/windows/win32/api/sysinfoapi/nf-sysinfoapi-gettickcount)=2E</p><p =
class=3D"blocks" style=3D"white-space: pre-wrap; word-wrap: break-word;">Sh=
ould we use monotonic high-resolution clocks here? (e=2Eg=2E QueryPerforman=
ceCounter() on Windows, clock_gettime(CLOCK_MONOTONIC) on the nicer OSes)</=
p></li><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-bot=
tom: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748/comme=
nt/7d00207b_d277b5b2?usp=3Demail">Patch Set #36, Line 369:</a> <code style=
=3D"font-family:monospace,monospace">            openvpn_gettimeofday(&amp;=
arrival, NULL);</code></p><p class=3D"blocks" style=3D"white-space: pre-wra=
p; word-wrap: break-word;">Same as above: high-resolution monotonic clock?<=
/p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/1748?usp=3Demail">change 1748</a>=2E To unsubscribe, or=
 for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenvpn=
=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=3D"=
http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" itemty=
pe=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"https:=
//gerrit=2Eopenvpn=2Enet/c/openvpn/+/1748?usp=3Demail"/><meta itemprop=3D"n=
ame" content=3D"View Change"/></div></div>

<div style=3D"display:none"> Ge=
rrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-Projec=
t: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master </div>=

<div style=3D"display:none"> Gerrit-Change-Id: I375a41749060b7d006647bc270=
02c55436c8a8bb </div>
<div style=3D"display:none"> Gerrit-Change-Number: 17=
48 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 36 </div>
<div styl=
e=3D"display:none"> Gerrit-Owner: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt=
; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arn=
e-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Revi=
ewer: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Reviewer: Steffan Karger &lt;steffan@karger=2Eme&gt; </div>
<d=
iv style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=
=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attenti=
on: Ralf Lici &lt;ralf@mandelbit=2Ecom&gt; </div>
<div style=3D"display:non=
e"> Gerrit-Attention: Lev Stipakov &lt;lstipakov@gmail=2Ecom&gt; </div>
<di=
v style=3D"display:none"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@r=
fc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: T=
ue, 22 Dec 2026 19:19:27 +0000 </div>
<div style=3D"display:none"> Gerrit-H=
asComments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes =
</div>

</body></html>
--EEg46hjTBFg=--


--===============2509503044872876041==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============2509503044872876041==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============2509503044872876041==--

