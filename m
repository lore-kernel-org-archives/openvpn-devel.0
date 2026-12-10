Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C32606A31A
	for <openvpn-devel@archiver.kernel.org>; Thu, 10 Dec 2026 20:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=cj4P9UPe;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=e6vWj0Uw;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=dN8nC5RH;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=XDIQ0CJe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zfHOVkbnmn+1Ix7roOfY/rydgmVISxHc3WW3Zi+MCsc=; b=cj4P9UPemeGxOloR7xNZVCmx3h
	7ZTVeulnGhNQlOOeHZHkWKy6UgZoJpNIwPZeymxZUc5ZO+H60YqxyezK01i+cYy7kAYjiR0pJJ5Sk
	FcINxBoVfKTrxffQktnr/u6LuP2UBau8Dvv93KcNJOfoYvH4SQH6fbmev2L79r05IwO0=;
Received: from [127.0.0.1] (helo=sfs-ml-1.v29.lw.sourceforge.com)
	by sfs-ml-1.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xbkZ2-0000000010v-0b8L;
	Thu, 10 Dec 2026 20:16:28 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-1.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xbkZ1-0000000010p-0UDC
 for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 20:16:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yxUBMlUYhvQmgXJhV83i1VDAl/G+JMtpybP4pV3PiLM=; b=e6vWj0Uw5q6GzECdxrAM667s0L
 q+CYP9eoKuq4qHffA6RQgfs6cC9qLX8BTYh93abO2j6xHVLfzelmGVfavhvZ4R4Q0u3EfyY63U1Ng
 po3UMaeyJnthyL0bfk+qhXH8o0X5Hcr7q8QP4LH3JmMttYHt7u+2CVAAA1x8+RzCbyEA=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=yxUBMlUYhvQmgXJhV83i1VDAl/G+JMtpybP4pV3PiLM=; b=dN8nC5RHo4RnWg6Kiv+CED6FNI
 /iRoYcInJm6CPlSeEj8pTq4ARKKz1uVVW+fRhYgW7lwPSedUif51VSvgHfP52HsQxARQVbQ5DGrpv
 QPjNpfj5NpmNgKRWe6ibFlxfbp6gzokNNcFXFK8Lv+xUgD9kbdI+VXXbZ+QDOIgUXfro=;
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xbkYy-000000004Bi-2mXS for openvpn-devel@lists.sourceforge.net;
 Thu, 10 Dec 2026 20:16:27 +0000
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso91915f8f.1
 for <openvpn-devel@lists.sourceforge.net>;
 Thu, 10 Dec 2026 12:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796933778; x=1797538578; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=yxUBMlUYhvQmgXJhV83i1VDAl/G+JMtpybP4pV3PiLM=;
 b=XDIQ0CJep8rieuriJVUhbGqpFzfGNEEg95qSiJmeNfSLNcR7sq3g1pWFk9W6eTcRfc
 OivalDOgaJ78/ggtt7x9yYP4vT1eIi5GS2XBQ4Iy6m+mOIKpcUGGZ5EyUsACEhZZ1v3N
 oaGNkqd/+twAjN9fSpnyejOqIaeDi9X0RXjPqo8zt4tU49E4VKVfKMYO2f4f/OctmG3t
 IIOjZ+0puXHYJsUcNYEfWWFrPY0x+yueDkm05OUUp3YfruSCvVSDG+KOeeS/gLh4egLe
 uT5X4y2h7TZ3afFRxtsy1j4xc2M4Hr7PiXATq4iwB1q9tpWrgn2UYWVfq9TN6ZWRgQBA
 pfKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796933778; x=1797538578;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=yxUBMlUYhvQmgXJhV83i1VDAl/G+JMtpybP4pV3PiLM=;
 b=114ljkZ2KOc72pe6ao0hU2QxB9hp7aLmNUtximdYlSy19KQJWE4EdC3Gr5BENRF02X
 /N0uvhE2CzBSAQVT2BZ0GRj2qXcWikUnveDF0SW3GVUZMGNcf9iySBHK5PMQ7vTW8L+l
 OKHE3rjo+x567R4AAb8H7X6MDoESXcbCt+fHE6nsxIsNYvT1pimdUyzGtufvMnl5zyTE
 ThCec6ZlvY3IZkZqNY4BlSHpKSNVg0Ry2ak+9MA1rPHSNOjO27C3nnvL4RjDff5EuzkA
 QMWbBWNgbND7FjCg9c/keNF+A/oMpZtppqBDO93lOlCPMbbKkzQHuQsV0muuHNbVDuas
 VUqA==
X-Forwarded-Encrypted: i=1;
 AL+hErEE/lqJy/VEXIU5ajJdC5bRE47I/kmYlGd7va4brxOQwl+n6sITy5WRgYbhQdGSPuUV1Ms/ZgIEmsK/zt8f@lists.sourceforge.net
X-Gm-Message-State: AB4q+uG+WpMKR8HQMaTsIIP+W9mNmuyG0dMczWQbNN0B1nngnKg2gsMN
 GEVwlTeHh8dhuTlzOMQuc5epSbr2Bc41Kaq3rOTKpZ+lmSuaZVvKj7P5QvWBrV6DtBDHBtgKwBu
 ZAU1/VtQWAcSVhC28cP+IXqHfoubn0xH1rIKGMDqr5uhZEE/Bo9Y8ri0cEJGkyUt5hm72T8cGfj
 +GH5Ld4Q==
X-Gm-Gg: AZFdTZe8hGfCecVzgfqgY4PNXRvjR9l2feUZGMKlvNTWgp3Hld8xMdtcxPaR6jVPCrU
 r9hd1R+KCZZIhmaKNY9fIofxacgRvpmNkGyloWNpSDglhRfeCwvXIxzMKEDGDneP9TNgsW9ClMq
 pk41xWxiORSIfVbiD7KD7pawRWMhsLGkYD2RaXB5wKwJLObjxxaFjEEV+DtOL7MOW9kTLjRH7AE
 9l2Gqs/FxAufgLt81DN8uxxJ+lusnOsRTA0WrA3bZOyXud4JkwfVZVOX8wxeNL6NlKVClaWHctW
 CpKt7B4JF6JfnX0MCtEsdYp+hSemk6DVwkX4Kk/xI+BOn0ELY0X+5wyYNHp/C3CfJlb6z978Yr7
 sO52vP7SIN7/cnF82y7dlHmaYUsp6Ma4ttRqCsa8cgJpJR+eHajdwtQts83S7bWWcNpfCIYBQRb
 CypL6AM63XROK/YVmP/GJrTjiMV9tow8KGjUsGDCviz9/d2vbjgzy+v3HbBCZ50uCgv3rv/fDyf
 GIGir9lo2lrTRimIA9gMD2voeRLRB5ykNgj2kpZG5t2EzQBzoWCXt8nxhaRvlQh3Fo5ewW268gt
 dADbKue/6M0r1vqcNIfdsxfMtOGqSuuhrQv1B2BJqLHGnWdYQSpYjbxH6icOKeJey4GPBk2Sc8O
 mp5vVs84IgDwuP/HGiSmzUqVcMeR4kJDs8b+vybsFJwR6Y0ELnSLwVREsxsBelEnq9OugFjk2Nu
 euM5gyz5v+tuF+vRj6dsyN4aLq7dnzHCJp4DA0
X-Received: by 2002:adf:e188:0:b0:4b8:5ccc:eed7 with SMTP id
 ffacd0b85a97d-4e33e2bf27dmr610154f8f.51.1796933777750; 
 Thu, 10 Dec 2026 12:16:17 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3418b3661sm628881f8f.20.2026.12.10.12.16.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 12:16:17 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Thu, 10 Dec 2026 20:16:14 +0000
To: Max Fillinger <max@max-fillinger.net>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 1
X-Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
X-Gerrit-Change-Number: 2416
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2416?usp=email>
X-Gerrit-Commit: 1ad4ac106c22b450f798b9accf7909ed84b243ac
X-Gerrit-Comment-Date: Thu, 10 Dec 2026 20:16:14 +0000
In-Reply-To: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
References: <gerrit.1796856616000.Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk2ODU2NjE2MDAwLklhNzgwYjJlMWQzM2Q3MmZlMmZmMzhiY2E2NTYxMTk4ZDI5YzhmNTNkQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <ab8d74c54aad7d081b635043316e5ee058b51631-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xbkYy-000000004Bi-2mXS
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: Check sscanf return
 values for remote-cert-ku
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= via Openvpn-devel
 <openvpn-devel@lists.sourceforge.net>
Reply-To: razvanc@mailbox.org, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net, frank@lichtenheld.com,
 max@max-fillinger.net
Cc: =?UTF-8?Q?R=C4=83zvan_Cojocaru_=28Code_Review=29?= <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Content-Type: multipart/mixed; boundary="===============4549577144287800089=="
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,PDS_BAD_THREAD_QP_64,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4549577144287800089==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="T3K0fUIMQIg="; charset=UTF-8

--T3K0fUIMQIg=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Max Fillinger=2E

R=C4=
=83zvan Cojocaru has posted comments on this change by Max Fillinger=2E ( h=
ttps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail )

Change subjec=
t: Check sscanf return values for remote-cert-ku
=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 1:

(1 comment)

File src/=
openvpn/options=2Ec:

https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416/comme=
nt/54d5d363_2990e5a0?usp=3Demail :
PS1, Line 7401:             int ret =3D =
sscanf(p[j], "%x", &(options->remote_cert_ku[j - 1]));
> I'm completely con=
fused now=2E [=E2=80=A6]
Your confusion it completely justified, I've not b=
een sufficiently clear, sorry=2E

"bit 8" is the ASN=2E1 bit number=2E KeyU=
sage bits are numbered MSB-first, so decipherOnly is the MSB of the second =
byte, and mbedTLS packs byte i at << (8 * i), which gives 0x8000=2E

OpenSS=
L differs: x509_verify_cert_ku() only reads bits 0=E2=80=937=2E

https://da=
tatracker=2Eietf=2Eorg/doc/html/rfc5280#section-4=2E2=2E1=2E3
https://githu=
b=2Ecom/Mbed-TLS/mbedtls/blob/7405a0a8a068e6d84e758578e08eee0559348f46/libr=
ary/x509=2Ec#L1393



-- 
To view, visit https://gerrit=2Eopenvpn=2Enet/c/o=
penvpn/+/2416?usp=3Demail
To unsubscribe, or for help writing mail filters,=
 visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-MessageT=
ype: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Change-Id=
: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d
Gerrit-Change-Number: 2416
Gerr=
it-PatchSet: 1
Gerrit-Owner: Max Fillinger <max@max-fillinger=2Enet>
Gerrit=
-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Frank=
 Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-Reviewer: R=C4=83zvan Cojocar=
u <razvanc@mailbox=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Es=
ourceforge=2Enet>
Gerrit-Attention: Max Fillinger <max@max-fillinger=2Enet>=

Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Comment=
-Date: Thu, 10 Dec 2026 20:16:14 +0000
Gerrit-HasComments: Yes
Gerrit-Has-L=
abels: No
Comment-In-Reply-To: Max Fillinger <max@max-fillinger=2Enet>
Comm=
ent-In-Reply-To: R=C4=83zvan Cojocaru <razvanc@mailbox=2Eorg>

--T3K0fUIMQIg=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Max Fillinger=2E </p>
<p>R=C4=83zvan Co=
jocaru has posted comments on this change by Max Fillinger=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416?usp=3Demail">View Chang=
e</a></p><p>1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li s=
tyle=3D"margin: 0; padding: 0;"><p>File src/openvpn/options=2Ec:</p><ul sty=
le=3D"list-style: none; padding: 0;"><li style=3D"margin: 0; padding: 0 0 0=
 16px;"><p style=3D"margin-bottom: 4px;"><a href=3D"https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2416/comment/54d5d363_2990e5a0?usp=3Demail">Patch Set #=
1, Line 7401:</a> <code style=3D"font-family:monospace,monospace">         =
   int ret =3D sscanf(p[j], &quot;%x&quot;, &amp;(options-&gt;remote_cert_k=
u[j - 1]));</code></p><p><blockquote style=3D"border-left: 1px solid #aaa; =
margin: 10px 0; padding: 0 10px;">I&#39;m completely confused now=2E [=E2=
=80=A6]</blockquote></p><p class=3D"blocks" style=3D"white-space: pre-wrap;=
 word-wrap: break-word;">Your confusion it completely justified, I&#39;ve n=
ot been sufficiently clear, sorry=2E</p><p class=3D"blocks" style=3D"white-=
space: pre-wrap; word-wrap: break-word;">&quot;bit 8&quot; is the ASN=2E1 b=
it number=2E KeyUsage bits are numbered MSB-first, so decipherOnly is the M=
SB of the second byte, and mbedTLS packs byte i at &lt;&lt; (8 * i), which =
gives 0x8000=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word=
-wrap: break-word;">OpenSSL differs: x509_verify_cert_ku() only reads bits =
0=E2=80=937=2E</p><p class=3D"blocks" style=3D"white-space: pre-wrap; word-=
wrap: break-word;">https://datatracker=2Eietf=2Eorg/doc/html/rfc5280#sectio=
n-4=2E2=2E1=2E3<br>https://github=2Ecom/Mbed-TLS/mbedtls/blob/7405a0a8a068e=
6d84e758578e08eee0559348f46/library/x509=2Ec#L1393</p></li></ul></li></ul><=
p>To view, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2416=
?usp=3Demail">change 2416</a>=2E To unsubscribe, or for help writing mail f=
ilters, visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demai=
l">settings</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailM=
essage"><div itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/=
ViewAction"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c=
/openvpn/+/2416?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Chang=
e"/></div></div>

<div style=3D"display:none"> Gerrit-MessageType: comment =
</div>
<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div sty=
le=3D"display:none"> Gerrit-Branch: master </div>
<div style=3D"display:non=
e"> Gerrit-Change-Id: Ia780b2e1d33d72fe2ff38bca6561198d29c8f53d </div>
<div=
 style=3D"display:none"> Gerrit-Change-Number: 2416 </div>
<div style=3D"di=
splay:none"> Gerrit-PatchSet: 1 </div>
<div style=3D"display:none"> Gerrit-=
Owner: Max Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"d=
isplay:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&=
gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Frank Lichtenheld =
&lt;frank@lichtenheld=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-=
Reviewer: R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div st=
yle=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@lists=2Eso=
urceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: M=
ax Fillinger &lt;max@max-fillinger=2Enet&gt; </div>
<div style=3D"display:n=
one"> Gerrit-Attention: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </d=
iv>
<div style=3D"display:none"> Gerrit-Comment-Date: Thu, 10 Dec 2026 20:1=
6:14 +0000 </div>
<div style=3D"display:none"> Gerrit-HasComments: Yes </di=
v>
<div style=3D"display:none"> Gerrit-Has-Labels: No </div>
<div style=3D"=
display:none"> Comment-In-Reply-To: Max Fillinger &lt;max@max-fillinger=2En=
et&gt; </div>
<div style=3D"display:none"> Comment-In-Reply-To: R=C4=83zvan=
 Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>

</body></html>
--T3K0fUIMQIg=--


--===============4549577144287800089==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============4549577144287800089==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============4549577144287800089==--

