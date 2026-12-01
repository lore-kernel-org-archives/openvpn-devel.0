Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94222606A333
	for <openvpn-devel@archiver.kernel.org>; Tue,  1 Dec 2026 15:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=OEuuuyNz;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=ToVHG8p4;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=HX9TqTFC;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=aUmpMXJN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N27kA4ZWM7QLG/iK7HqZfRmnyqhf2P61eSR76QRHCSs=; b=OEuuuyNzGn5SK5sSKC6aNKB17i
	Ixb16S/xXfcijihCpHjvtoCS3oS1inDzn4YLFXp6nrsdOjQ3LIoULdRk2PgJno88Uw24/o4FCzou2
	4dP9wthyttCbk8cOSTiBZY5unjYj0zc7EZTL6pcROAxTlBTvbqg78PgvLwoDGcneaXmA=;
Received: from [127.0.0.1] (helo=sfs-ml-2.v29.lw.sourceforge.com)
	by sfs-ml-2.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xYPpq-000000007Bo-3cd8;
	Tue, 01 Dec 2026 15:32:02 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-2.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xYPpq-000000007Be-0CN9
 for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 15:32:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/vENIdEk0Ydk38+xk0GVE3Opy3p5Lq+mkuJ73ZKmo/o=; b=ToVHG8p4SgYVf58kaO93vblMVH
 pY4RZkq9ClDqb86qFTY1pZOnFX8PEx7R0RWi7o0cLfMu6Yn+G8LtxgaMw7E2n9Ukdt3QSZsvTfLOx
 W0DWvQQOXpugruhV1Kd6A5spMo0bnok28VlnMQU3pr5EA+QB3NEoYPkwF0Bv3l5vKQs0=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=/vENIdEk0Ydk38+xk0GVE3Opy3p5Lq+mkuJ73ZKmo/o=; b=HX9TqTFCpLzLl/3gg/Fz9/idTG
 SpeCkMt6DnI93yssD8b7hliWvrHSsCehu6exfV8VI3Hq+LUx64NxdW5mhptTTpbrzHMPnwHUw6bhJ
 1b5qftAmX77KkYq8Xc6KnEU/yF4ygnfizmrW5/aPvsL3ScIJSogk9HHnlQSH+h5txcHQ=;
Received: from mail-wr1-f43.google.com ([209.85.221.43])
 by sfi-mx-1.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xYPpl-000000007hY-23qh for openvpn-devel@lists.sourceforge.net;
 Tue, 01 Dec 2026 15:32:01 +0000
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso10655888f8f.2
 for <openvpn-devel@lists.sourceforge.net>;
 Tue, 01 Dec 2026 07:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796139111; x=1796743911; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/vENIdEk0Ydk38+xk0GVE3Opy3p5Lq+mkuJ73ZKmo/o=;
 b=aUmpMXJN+ZTZtOvwZZGTGu3D6v+O9trKn4nQa5e9ybiJHU2xDc2zjIFEO0ngPEoLHB
 WrV5PlHSHK/3vaecwnR/Swom5zucPxM6PzMVvK/Q7IT2zhiJ6/fNG+VZXQDYTpLPcOMD
 G3luDe+VYMFgpyHr4ZYL+0j2szxenSfdp4+VePn18id1g0jdEU0TdKhzK5hUy+nsqSLP
 6jDX3L11SiFQQRp1aKRuXRJMsMs2O71+LahxA+SOUQDaj1iRBp5VX/2lEkPOq2femnKQ
 i5N4AuybpbxeY1Jitegs7ygif4YMlV5EtvU/3jP6/ZufMmpyW3O3ERz9s38256YQVA+L
 lMTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796139111; x=1796743911;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/vENIdEk0Ydk38+xk0GVE3Opy3p5Lq+mkuJ73ZKmo/o=;
 b=w/2H1oVTSSZrIrWtDWH/k3iFKhlLt1ZgDG3LdDIb18DaRJPN950gmgqxU6fKYToHZ7
 7IjfFSn6Bworm+AdN1NTS2+ZchD73KK55Kifmjdk5dSf9rxSDcxFDnOUhY0de5LqLOHv
 8U6qFOoc/fPpUmxmBj84/UG3OZe++QHVNICjSxMv38xjSpcBh7Oh2VvUauO+YvJZxrPq
 K8wj7PAuz18WyiLn3Q6YF7k62TmjpaALh0xXUQEwhMp7Yni+xlbHtOrkvXiA/zHFJvWP
 s3TMM0gPxQWLo0d4E+R1L2EGCrWkmy/F4Ldd4sq3Db/aJ9MZYOeOZ23tJhrr0LcWmuJ9
 kj7g==
X-Forwarded-Encrypted: i=1;
 AL+hErHSBWQ8jfkTsHl8K5MWUnKgZ72+KYjZvbGEWxNjE1MtRMa7C8IHQOjMaoCZZEYYV1fWi/MCtd+9BJUQJZ9L@lists.sourceforge.net
X-Gm-Message-State: APuU4Z+NLszaWcQ72qJlpikqaauInkqlVi6jOlH73Y4MDNt9on8u15mM
 bHpImJoROnXw1PgbFuLfg51FZ0FrQAgs5UzVQpCIAacr97dXHKWmfT+YVSy0M8FyswAlpRWPmsH
 ttHbv/527Lj/+pn/uj3ungwJRI32poMVjWDHVhDdtwij2c54ZCqSjN5bdzBoJoXkt+swJ
X-Gm-Gg: AZFdTZeIo0XhCN4mkeAcT5/7tqkAfax9UHD4NnF7FTOxAm1tcJn7SuDNqEr7AeLKk/U
 uaPF/bGbuoYT6WXAf/qUikypt95tkdFE3aG++wN1g1HD3TGqAaA1cYQjBMCYYCaITqGLszbbvSB
 sEBt+LpoDMMkX9g0U8cvz6eOws7nuQmilnHx7u2MxQ07pzsoQ5CXEgO4Ho3ySeTH1vciEnUNy0Y
 QCaRak4lkErdJxdgWYUYXgFhInJn0mQxhGEBAOFobh9BJ6MeyzX/Xd/ge+Hk6mDwz/1iI2QbeFo
 2eRvLniny1mYLH5TCm5Yro1whlPjuF48sBtl7jijF7lt2n3nII0BJI7L4HjZxcnTeXNlSsfuBZh
 Jk9+DvVE31ubrPq/Q6JxyAgTs4QQKBtFbcy4+LHHJ4P36QMopmRCQLYbuoaRin1DbqOcHu2K3Kq
 fvdRoGQliButWrWcwKFJOJyVBnHMixpyTMrp2SDLuuH+EfZHxxrlZA3253VIZ2HUluyxpXi0G8x
 nM5YQ5gjILDyfpshQB7LCRUAtivssjAI5qTb7Bei9tFQpEIdr4OUZ0qk1AzJtX30rQHCYdFBi6n
 z5lurEe8eupw/uQQayzR+HTdWTHt28M8IGmLPblsteOHZl2u4UVZ8OY4nX7XWGL7ztx4z4Z0b6y
 d6DKysdeSCxEGQmaGyMYhIESiZ6c8ZAcgDRk2U5A9j9TINimUrCxiJNw8GXt/FBRkxeGuWLs+iB
 JtNTYxXgLehEfbhg==
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id
 5b1f17b1804b1-4bb8881c726mr949812545e9.5.1796139110420; 
 Tue, 01 Dec 2026 07:31:50 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb88402ce9sm844948485e9.0.2026.12.01.07.31.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:31:50 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Tue, 1 Dec 2026 15:31:48 +0000
To: Selva Nair <selva.nair@gmail.com>, opidopiopi@gmail.com
Auto-Submitted: auto-generated
X-Gerrit-MessageType: comment
X-Gerrit-PatchSet: 7
X-Gerrit-Change-Id: I09e55085cde6dbc0040e111a42128527d59832b8
X-Gerrit-Change-Number: 2148
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2148?usp=email>
X-Gerrit-Commit: d14b07e352a506318e40a8c6617aadcac674fb85
X-Gerrit-Comment-Date: Tue, 1 Dec 2026 15:31:48 +0000
In-Reply-To: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
References: <gerrit.1794059437000.I09e55085cde6dbc0040e111a42128527d59832b8@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0MDU5NDM3MDAwLkkwOWU1NTA4NWNkZTZkYmMwMDQwZTExMWE0MjEyODUyN2Q1OTgzMmI4QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <5937625e8fcce070c1227f2b10334765900083f6-EmailReviewComments-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xYPpl-000000007hY-23qh
Subject: [Openvpn-devel] [M] Change in openvpn[master]: Implement multiline
 responses for pkcs11-id commands
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, selva.nair@gmail.com,
 opidopiopi@gmail.com, openvpn-devel@lists.sourceforge.net,
 frank@lichtenheld.com, yura.uddr@gmail.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 Yuriy Darnobyt <yura.uddr@gmail.com>, Arne Schwabe <arne-openvpn@rfc2549.org>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============1725076952628315523=="
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1725076952628315523==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="Nw7IfyR3huE="; charset=UTF-8

--Nw7IfyR3huE=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe, Frank Lichtenheld, Selv=
a Nair, Yuriy Darnobyt, opidopiopi@gmail=2Ecom=2E

Gert Doering has posted =
comments on this change by opidopiopi@gmail=2Ecom=2E ( https://gerrit=2Eope=
nvpn=2Enet/c/openvpn/+/2148?usp=3Demail )

Change subject: Implement multil=
ine responses for pkcs11-id commands
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E


Patch Set 7: Code-Review-1

(1 comment)

Patchse=
t:

PS7: 
Alas, Frank and the Integer crusade crossed the streams here=2E=
=2E=2E trying to build this on top of today's master with -Werror errors ou=
t with

```
manage=2Ec:923:30: error: implicit conversion changes
      sig=
nedness: 'int' to 'unsigned int' [-Werror,-Wsign-conversion]
  923 |       =
  unsigned int count =3D pkcs11_management_id_count();
      |             =
         ~~~~~   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
manage=2Ec:939:42: error: imp=
licit conversion changes
      signedness: 'unsigned int' to 'int' [-Werror=
,-Wsign-conversion]
  939 |             if (pkcs11_management_id_get(i, &id=
, &base64))
      |                 ~~~~~~~~~~~~~~~~~~~~~~~~ ^
```

can you=
 please rebase, configure with `--enable-werror`, adjust, and push a new ve=
rsion?  thanks=2E=2E=2E



-- 
To view, visit https://gerrit=2Eopenvpn=2Ene=
t/c/openvpn/+/2148?usp=3Demail
To unsubscribe, or for help writing mail fil=
ters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail

Gerrit-Mes=
sageType: comment
Gerrit-Project: openvpn
Gerrit-Branch: master
Gerrit-Chan=
ge-Id: I09e55085cde6dbc0040e111a42128527d59832b8
Gerrit-Change-Number: 2148=

Gerrit-PatchSet: 7
Gerrit-Owner: opidopiopi@gmail=2Ecom
Gerrit-Reviewer: A=
rne Schwabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Reviewer: Gert Doering <ger=
t@greenie=2Emuc=2Ede>
Gerrit-Reviewer: Selva Nair <selva=2Enair@gmail=2Ecom=
>
Gerrit-CC: Frank Lichtenheld <frank@lichtenheld=2Ecom>
Gerrit-CC: Yuriy D=
arnobyt <yura=2Euddr@gmail=2Ecom>
Gerrit-CC: openvpn-devel <openvpn-devel@l=
ists=2Esourceforge=2Enet>
Gerrit-Attention: Selva Nair <selva=2Enair@gmail=
=2Ecom>
Gerrit-Attention: opidopiopi@gmail=2Ecom
Gerrit-Attention: Arne Sch=
wabe <arne-openvpn@rfc2549=2Eorg>
Gerrit-Attention: Frank Lichtenheld <fran=
k@lichtenheld=2Ecom>
Gerrit-Attention: Yuriy Darnobyt <yura=2Euddr@gmail=2E=
com>
Gerrit-Comment-Date: Tue, 01 Dec 2026 15:31:48 +0000
Gerrit-HasComment=
s: Yes
Gerrit-Has-Labels: Yes

--Nw7IfyR3huE=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe, Frank Lichtenheld, Selva Nair, Yuriy Da=
rnobyt, opidopiopi@gmail=2Ecom=2E </p>
<p>Gert Doering has posted comments =
on this change by opidopiopi@gmail=2Ecom=2E</p><p>Patch set 7:<span style=
=3D"border-radius: 3px; display: inline-block; margin: 0 2px; padding: 4px;=
background-color: #ffd4d4;">Code-Review -1</span></p><p><a href=3D"https://=
gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Demail">View Change</a></p><p>=
1 comment:</p><ul style=3D"list-style: none; padding: 0;"><li style=3D"marg=
in: 0; padding: 0;"><p>Patchset:</p><ul style=3D"list-style: none; padding:=
 0;"><li style=3D"margin: 0; padding: 0 0 0 16px;"><p style=3D"margin-botto=
m: 4px;"><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?tab=3Dc=
omments&amp;usp=3Demail">Patch Set #7:</a> </p><p class=3D"blocks" style=3D=
"white-space: pre-wrap; word-wrap: break-word;">Alas, Frank and the Integer=
 crusade crossed the streams here=2E=2E=2E trying to build this on top of t=
oday&#39;s master with -Werror errors out with</p><pre class=3D"blocks" sty=
le=3D"font-family: monospace,monospace; white-space: pre-wrap;">```<br>mana=
ge=2Ec:923:30: error: implicit conversion changes<br>      signedness: &#39=
;int&#39; to &#39;unsigned int&#39; [-Werror,-Wsign-conversion]<br>  923 | =
        unsigned int count =3D pkcs11_management_id_count();<br>      |    =
                  ~~~~~   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~<br>manage=2Ec:939:42=
: error: implicit conversion changes<br>      signedness: &#39;unsigned int=
&#39; to &#39;int&#39; [-Werror,-Wsign-conversion]<br>  939 |             i=
f (pkcs11_management_id_get(i, &amp;id, &amp;base64))<br>      |           =
      ~~~~~~~~~~~~~~~~~~~~~~~~ ^<br>```</pre><p class=3D"blocks" style=3D"w=
hite-space: pre-wrap; word-wrap: break-word;">can you please rebase, config=
ure with `--enable-werror`, adjust, and push a new version?  thanks=2E=2E=
=2E</p></li></ul></li></ul><p>To view, visit <a href=3D"https://gerrit=2Eop=
envpn=2Enet/c/openvpn/+/2148?usp=3Demail">change 2148</a>=2E To unsubscribe=
, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eopenv=
pn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2148?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: comment </div>
<div style=3D"display:none"> Gerrit-P=
roject: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: master <=
/div>
<div style=3D"display:none"> Gerrit-Change-Id: I09e55085cde6dbc0040e1=
11a42128527d59832b8 </div>
<div style=3D"display:none"> Gerrit-Change-Numbe=
r: 2148 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 7 </div>
<div =
style=3D"display:none"> Gerrit-Owner: opidopiopi@gmail=2Ecom </div>
<div st=
yle=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc254=
9=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Gert Doeri=
ng &lt;gert@greenie=2Emuc=2Ede&gt; </div>
<div style=3D"display:none"> Gerr=
it-Reviewer: Selva Nair &lt;selva=2Enair@gmail=2Ecom&gt; </div>
<div style=
=3D"display:none"> Gerrit-CC: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-CC: Yuriy Darnobyt &lt;yura=
=2Euddr@gmail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-CC: open=
vpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>
<div style=
=3D"display:none"> Gerrit-Attention: Selva Nair &lt;selva=2Enair@gmail=2Eco=
m&gt; </div>
<div style=3D"display:none"> Gerrit-Attention: opidopiopi@gmai=
l=2Ecom </div>
<div style=3D"display:none"> Gerrit-Attention: Arne Schwabe =
&lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerr=
it-Attention: Frank Lichtenheld &lt;frank@lichtenheld=2Ecom&gt; </div>
<div=
 style=3D"display:none"> Gerrit-Attention: Yuriy Darnobyt &lt;yura=2Euddr@g=
mail=2Ecom&gt; </div>
<div style=3D"display:none"> Gerrit-Comment-Date: Tue=
, 01 Dec 2026 15:31:48 +0000 </div>
<div style=3D"display:none"> Gerrit-Has=
Comments: Yes </div>
<div style=3D"display:none"> Gerrit-Has-Labels: Yes </=
div>

</body></html>
--Nw7IfyR3huE=--


--===============1725076952628315523==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============1725076952628315523==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============1725076952628315523==--

